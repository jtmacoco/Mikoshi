// SPDX-License-Identifier: GPL-2.0
#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt

#include <linux/cdev.h>
#include <linux/device.h>
#include <linux/fs.h>
#include <linux/init.h>
#include <linux/module.h>
#include <linux/slab.h>
#include <linux/uaccess.h>

#define DEVICE_NAME "kbank"

MODULE_LICENSE("GPL v2");
MODULE_AUTHOR("Jonathan");
MODULE_DESCRIPTION("Kbank driver");

static int size    = 4096;
static int nbanks  = 4;
static int fail_at;

module_param(nbanks, int, 0444);
module_param(size, int, 0444);
module_param(fail_at, int, 0444);

MODULE_PARM_DESC(nbanks, "number of devices (1..8)");
MODULE_PARM_DESC(size, "buffer size per bank in bytes (1..65536)");
MODULE_PARM_DESC(fail_at, "test hook: force an init step to fail (0..5)");

static struct class *kbank;

struct kbank_ctx {
	dev_t kbank_dev;
	struct kbank_bank *banks;
	struct cdev my_cdev;
};

struct kbank_bank {
	size_t data_len;
	char *buffer;
};

static struct kbank_ctx ctx;

static ssize_t kbank_read(struct file *flip, char __user *ubuf, size_t count, loff_t *off)
{
	struct kbank_bank *my_bank = (struct kbank_bank *) flip->private_data;
	size_t data_len = my_bank->data_len;
	size_t remaining = data_len - *off;
	size_t bytes_to_copy = 0;

	if (*off >= data_len)
		return 0;

	bytes_to_copy = count > remaining ? remaining : count;

	if (copy_to_user(ubuf, my_bank->buffer +  *off, bytes_to_copy)) {
		pr_debug("failed to copy to user\n");
		return -EFAULT;
	}

	*off += bytes_to_copy;

	return bytes_to_copy;
}

static ssize_t kbank_write(struct file *flip, const char __user *ubuf, size_t count, loff_t *off)
{
	/*
	 * a) Shared state: the one struct kbank_bank that every open() points
	 *    flip->private_data at. Two of its fields are shared:
	 *      - my_bank->buffer[]  (the bytes themselves)
	 *      - my_bank->data_len  (how much of buffer is valid)
	 *    *off is NOT shared between separate open() calls: each struct file
	 *    has its own f_pos. It is shared only if the fd is shared
	 *    (fork, dup, threads).
	 *
	 * b) Colliding operations: two kbank_write() calls running at once.
	 *    1. O_APPEND:   *off = data_len;   (read)
	 *       ...                            (other writer runs here)
	 *       my_bank->data_len = *off;      (write)
	 *       Both writers read the same data_len, so both get the same *off.
	 *    2. copy_from_user(my_bank->buffer + *off, ...) then copies both
	 *       writers' data into the same bytes of buffer, so one overwrites
	 *       the other, or their bytes end up mixed together.
	 *    3. if (*off > my_bank->data_len) my_bank->data_len = *off;
	 *       This compare-and-set is not atomic. A writer with a smaller *off
	 *       can store its value after a writer with a larger one, which
	 *       shrinks data_len and hides data that really was written.
	 *
	 * c) What a user sees. Start from an empty bank (e.g. reload the module)
	 *    with the default 4096-byte size. Each line below is 9 bytes, and
	 *    2 x 200 x 9 = 3600 bytes fits, so without a race the bank would
	 *    end up holding exactly 400 lines.
	 *
	 *      T1: for i in $(seq 200); do echo AAAAAAAA >> /dev/kbank0; done
	 *      T2: for i in $(seq 200); do echo BBBBBBBB >> /dev/kbank0; done
	 *
	 *    then:
	 *      wc -l < /dev/kbank0                 -> fewer than 400
	 *      grep -vxE 'A{8}|B{8}' /dev/kbank0   -> lines like "AAAABBBB"
	 *
	 *    Because the bank never fills, a count under 400 can only come from
	 *    a race: two appends got the same *off, so one overwrote the other.
	 *    Every echo still exits 0, so nobody is told their data was lost.
	 */
	struct kbank_bank *my_bank = (struct kbank_bank *) flip->private_data;
	size_t bytes_to_write = 0;
	size_t data_len = my_bank->data_len;
	size_t remaining = 0;

	if (flip->f_flags & O_APPEND)
		*off = data_len;

	if (*off >= size)
		return -ENOSPC;

	remaining = size - *off;
	bytes_to_write = count > remaining ? remaining : count;

	if (copy_from_user(my_bank->buffer + *off, ubuf, bytes_to_write)) {
		pr_debug("failed to copy from user\n");
		return -EFAULT;
	}
	*off += bytes_to_write;

	if (*off > my_bank->data_len)
		my_bank->data_len = *off;

	return bytes_to_write;
}

static int kbank_open(struct inode *inode, struct file *flip)
{
	int access_mode = flip->f_flags & O_ACCMODE;
	unsigned int minor = iminor(inode);

	flip->private_data = &ctx.banks[minor];
	if ((access_mode == O_WRONLY || access_mode == O_RDWR) && (flip->f_flags & O_TRUNC))
		ctx.banks[minor].data_len = 0;

	return nonseekable_open(inode, flip);
}

static const struct file_operations kbank_fops = {
	.read  = kbank_read,
	.write = kbank_write,
	.open  = kbank_open,
	.owner = THIS_MODULE
};

static int __init kbank_init(void)
{
	int ret = 0;
	size_t i = 0;

	if (size > 65536 || size <= 0) {
		pr_err("range is 1-65536, size:%d\n", size);
		return -EINVAL;
	}
	if (nbanks > 8 || nbanks <= 0) {
		pr_err("range is 1-8, nbanks:%d\n", nbanks);
		return -EINVAL;
	}
	if (fail_at > 5 || fail_at < 0) {
		pr_err("range is 0-5, fail_at:%d\n", fail_at);
		return -EINVAL;
	}

	ret = alloc_chrdev_region(&ctx.kbank_dev, 0, nbanks, DEVICE_NAME);
	if (ret) {
		pr_err("Failed to allocate device numbers\n");
		return ret;
	}
	ctx.banks = (fail_at == 1) ? NULL : kcalloc(nbanks, sizeof(*ctx.banks), GFP_KERNEL);
	if (unlikely(!ctx.banks)) {
		ret = -ENOMEM;
		pr_err("failed kcalloc\n");
		goto err_unregister_chrdev;
	}

	for (i = 0; i < nbanks; ++i) {
		if (fail_at == 2 && i == nbanks-1)
			ctx.banks[i].buffer = NULL;
		else
			ctx.banks[i].buffer = kzalloc(size, GFP_KERNEL);

		if (unlikely(!ctx.banks[i].buffer)) {
			pr_err("failed at allocating buffers\n");
			ret = -ENOMEM;
			goto err_buf_free;
		}
		ctx.banks[i].data_len = 0;
	}
	cdev_init(&ctx.my_cdev, &kbank_fops);
	ret = (fail_at == 3) ? -ENODEV : cdev_add(&ctx.my_cdev, ctx.kbank_dev, nbanks);

	if (ret) {
		pr_err("Failed to register character device\n");
		goto err_buf_free;
	}

	kbank = (fail_at == 4) ? ERR_PTR(-ENODEV) : class_create("kbank");
	if (IS_ERR(kbank)) {
		pr_err("failed creating the class\n");
		ret = PTR_ERR(kbank);
		goto err_cdev_del;
	}
	for (i = 0; i < nbanks; ++i) {
		struct device *dev;

		if (fail_at == 5 && i == nbanks - 1)
			dev = ERR_PTR(-ENODEV);
		else
			dev = device_create(kbank, NULL,
		       MKDEV(MAJOR(ctx.kbank_dev), MINOR(ctx.kbank_dev) + i),
		       NULL, "kbank%zu", i);

		if (IS_ERR(dev)) {
			pr_err("failed creating device kbank%zu\n", i);
			ret = PTR_ERR(dev);
			goto err_destroy_devices;
		}
	}
	pr_info("registered %d devices, major %u (size=%d)\n", nbanks, MAJOR(ctx.kbank_dev), size);
	return 0;

err_destroy_devices:
	while (i--)
		device_destroy(kbank, MKDEV(MAJOR(ctx.kbank_dev),
			      MINOR(ctx.kbank_dev) + i));
	class_destroy(kbank);
err_cdev_del:
	cdev_del(&ctx.my_cdev);
err_buf_free:
	for (i = 0; i < nbanks; ++i)
		kfree(ctx.banks[i].buffer);
	kfree(ctx.banks);
	ctx.banks = NULL;
err_unregister_chrdev:
	unregister_chrdev_region(ctx.kbank_dev, nbanks);
	return ret;
}

static void __exit kbank_exit(void)
{
	int i = 0;

	for (; i < nbanks; ++i) {
		device_destroy(kbank, MKDEV(MAJOR(ctx.kbank_dev),
			      MINOR(ctx.kbank_dev) + i));
	}
	class_destroy(kbank);
	cdev_del(&ctx.my_cdev);

	for (i = 0; i < nbanks; ++i)
		kfree(ctx.banks[i].buffer);
	kfree(ctx.banks);
	unregister_chrdev_region(ctx.kbank_dev, nbanks);
	pr_info("unregistered\n");
}

module_init(kbank_init);
module_exit(kbank_exit);
