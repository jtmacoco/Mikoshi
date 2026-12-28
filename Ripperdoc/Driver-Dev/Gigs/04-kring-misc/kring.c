// SPDX-License-Identifier: GPL-2.0
#include <linux/cdev.h>
#include <linux/device.h>
#include <linux/fs.h>
#include <linux/init.h>
#include <linux/module.h>
#include <linux/slab.h>
#include <linux/uaccess.h>

MODULE_LICENSE("GPL v2");
MODULE_DESCRIPTION("kring driver");
static uint size = 4096;
module_param(size, uint, 0444);

static int __init kring_init(void) {
	return 0;
}
static void __exit kring_exit(void) {
}
module_init(kring_init);
module_exit(kring_exit);
