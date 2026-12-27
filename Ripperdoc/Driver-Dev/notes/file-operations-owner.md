---
title: file_operations .owner
source: "[[Driver Dev Notes]]"
aliases: [.owner, THIS_MODULE, module refcount, try_module_get, module_put, fops_get]
tags: [linux-kernel, drivers, level-2, module-refcount, ripperdoc]
level: 2
status: learning
created: 2026-12-24
updated: 2026-12-27
related: ["[[struct-class]]", "[[file-position-ppos]]"]
sources: [include/linux/fs.h, fs/char_dev.c, fs/file_table.c, include/linux/module.h]
---

# file_operations .owner

## Summary
`.owner` tells the kernel which module a set of fops belongs to. The kernel uses it to raise that module's reference count on every `open()` and lower it on the final close. While the count is above 0, `rmmod` refuses, so your code can't vanish while a file still points at it.

## Analogy
A building that can't be demolished while anyone is signed in. The module is the building, `rmmod` is the demolition crew, and the refcount is the sign-in sheet at the front desk.
- Each `open()` is one signature, made by the front desk (the kernel) *before* you walk in. The final close signs you out.
- `fork()`/`dup()` copy the visitor's badge, not the signature. The visit ends only when the last copy of the badge is handed back.
- No `.owner` means no sign-in sheet. The crew sees nobody listed and knocks the building down with you inside.

## Key APIs
- `THIS_MODULE` (`linux/export.h`, via `module.h`): pointer to your own `struct module`. It's NULL when the code is built in, which is fine because built-in code can't be unloaded.
- `fops_get(fops)` (`linux/fs.h`): calls `try_module_get(fops->owner)`. `chrdev_open()` runs it *before* your `.open`.
- `fops_put(fops)` (`linux/fs.h`): calls `module_put()`. Runs *after* your `.release`, on the final close.

## How to use it
Set it once in the fops. Never count opens yourself.

```c
static const struct file_operations demo_fops = {
	.owner = THIS_MODULE,
	.open  = demo_open,
};
```

- One reference per `struct file`: two `open()` calls = 2; `fork()`/`dup()` share a file, so they add none.
- See the count in the "Used by" column of `lsmod`.

## Pitfalls
- Leaving it out: a NULL owner means "nothing to pin", so opens still work and there's no warning. `rmmod` then succeeds with a file open, and the next `read()`, or even `close()`, uses freed module memory → oops (skipped in the 12-24 quiz).
- Calling `try_module_get(THIS_MODULE)` in `.open` instead: racy, because your code must already be running to protect itself. LDD3-era code used `MOD_INC_USE_COUNT` this way; it's long gone.
- It protects the module's *code*, not your data. Races on `data_len` still need a lock.
- Miscounting references (12-27 check): two opens, then `fork()`, is 2, not 4. The parent exiting changes nothing while the child still has both fds.

## Check yourself
> [!question]- `.owner` is missing, a process has the device open, and you run `rmmod`. What happens?
> `rmmod` succeeds because the count is 0. The open file still points at freed fops, so the next call through it is likely to oops.

> [!question]- Why does the kernel take the reference, not your `.open`?
> The module has to be pinned before any of its code runs. If `.open` did it, `rmmod` could slip in first.
