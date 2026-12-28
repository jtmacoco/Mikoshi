---
title: 04 Kring Misc
source: "[[Driver Dev]]"
tags: [ripperdoc, driver-dev, gig]
level: 3
status: in-progress
created: 2026-12-27
---

# 04: kring (a misc device over a ring buffer)

Level 3, first exercise. One device, `/dev/kring`, that keeps the **last**
`size` bytes written to it, like a tiny `dmesg`. When it's full, new bytes push
out the oldest ones, so a write never fails for lack of space.

What's new, and what's coming back:
- **`miscdevice`** replaces the whole region / cdev / class / device stack.
- **Ring buffer**: the data can wrap around the end of the array.
- **`llseek`**: you write it by hand.
- **`*ppos`** (weak spot): a file position is no longer an index into your buffer.
- **`.owner`** (weak spot): the test counts references across `fork()`.
- **printk specifiers** (weak spot): four different types in two log lines.

Expect 1–2 hours.

## Spec

Write `kring.c`, a module named `kring`.

### Module parameter

| Parameter | Type | Default | sysfs perms | Description |
|---|---|---|---|---|
| `size` | uint | `4096` | 0444 | ring capacity in bytes (1..65536) |

Out of range → log one line and fail the load with `-EINVAL`. `size` does
**not** have to be a power of two.

### Load and unload

- One struct holds all the driver's state, **including the
  `struct miscdevice` itself**.
- Allocate the buffer, then register the misc device with a dynamic minor and
  the name `kring`. If registering fails, undo the allocation.
- After registering, log exactly:
  `kring: registered /dev/kring, minor <minor> (size=<size>)`
- On unload, log exactly:
  `kring: unregistered (held <len> of <size> bytes, <total> written)`

| Value | Type |
|---|---|
| `minor` | whatever `struct miscdevice` uses |
| `size` | `unsigned int` |
| `len`: valid bytes in the ring now | `size_t` |
| `total`: bytes accepted by `write` since load | `u64` |

### File position

Position 0 is always the **oldest byte still in the ring**, wherever it sits in
the array. Position `len` is the end. Example with `size=8`, after writing
`ABCDEFGH` and then `xy`:

```
array index:   0 1 2 3 4 5 6 7
contents:      x y C D E F G H
position:      6 7 0 1 2 3 4 5     → cat prints CDEFGHxy
```

### File operations

- Reach your state **only** through `filp->private_data`. You shouldn't need
  an `.open`; find out what the misc core puts there for you.
- **read** at `*ppos`: return 0 at or past `len`. Otherwise copy
  `min(count, len - *ppos)` bytes in **one** call, even if they wrap around the
  end of the array. Advance `*ppos` and return the number copied.
- **write**: always adds at the end of the ring and returns `count`. It neither
  uses nor changes `*ppos`. If `count > size`, only the last `size` bytes
  survive, but the whole write counts as accepted. `O_TRUNC` and `O_APPEND`
  change nothing.
- **llseek**: support `SEEK_SET`, `SEEK_CUR` and `SEEK_END`. A result below 0
  or above `len`, or any other `whence`, returns `-EINVAL` and leaves the
  position alone. Otherwise store and return the new position.
  Write the logic yourself; no `*_llseek()` helpers.
- Bad user pointer → `-EFAULT`, with `*ppos`, `len` and `total` unchanged.
- `rmmod kring` is refused while `/dev/kring` is open.

### Constraints

- Messages get their prefix from `pr_fmt`. Nothing is logged from `read`,
  `write` or `llseek`.
- Byte counts are `size_t`; positions are `loff_t`.
- `checkpatch.pl --no-tree -f kring.c`: 0 errors, 0 warnings. On the host:
  `perl ~/kernel-dev/linux/scripts/checkpatch.pl --no-tree -f kring.c`
- No locking yet (Level 5). Assume one writer at a time.

## Concepts exercised

- `misc_register()` / `misc_deregister()`, `MISC_DYNAMIC_MINOR`
- `container_of()`
- Ring arithmetic: logical position → array index, copies split in two
- `llseek`, `f_pos`, `*ppos`
- `.owner` and the module refcount
- `copy_to_user()` / `copy_from_user()`, printk specifiers

## Where to read

- `include/linux/miscdevice.h`: the struct and the two functions
- `drivers/char/misc.c`: `misc_open()` is short. Look for what it does with
  `private_data` and with your `fops`.
- `include/linux/container_of.h`
- `Documentation/core-api/printk-formats.rst`: integer types
- LDD3 ch. 6 covers `llseek`. Its scull example only rejects negative
  positions; yours has an upper limit too.

Tip: work the wrap out on paper with `size=8` before you write any code.

## Testing

Build and test **inside the Ubuntu VM**:

```sh
make clean; make
./test.sh        # uses sudo; output is also saved to test_output.txt
```

`test.sh` covers loading, log lines, refcounts and unloading. It calls
`ring_test.py` for exact `read`/`write`/`lseek` checks. A leaked buffer won't
show up in the test; the review checks that by reading the code.

By hand:
```sh
sudo insmod kring.ko size=8
printf ABCDEFGH | sudo tee /dev/kring >/dev/null
printf xy | sudo tee /dev/kring >/dev/null
sudo cat /dev/kring; echo      # CDEFGHxy
grep kring /proc/misc
```

## Questions to answer

1. Which four or five calls from 03's init does `misc_register()` replace? What
   do you give up by using it?
2. A process opens `/dev/kring` twice, then forks. The parent closes one of its
   fds. What is the module refcount after each step, and why?
3. What exactly makes `cat /dev/kring` stop? Name the call, its return value,
   and the line of yours that causes it.
4. The ring is full and `copy_from_user()` fails partway through a write. You
   leave `len` alone. Is the old data still intact?
5. A reader is at position 4 in a full ring and someone writes 3 bytes. Which
   byte does the reader get next, and what did it miss?

## Stretch goals

- **Stream positions:** make `*ppos` count from the first byte ever written, so
  a reader isn't shifted when old data drops out. What should `read` do when
  its position has already been overwritten?
- **Compare:** replace your `llseek` with `fixed_size_llseek()`
  (`fs/read_write.c`). Which `whence` values now behave differently?
