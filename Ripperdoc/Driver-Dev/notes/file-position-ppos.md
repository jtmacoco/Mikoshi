---
title: File position loff_t *ppos
source: "[[Driver Dev Notes]]"
aliases: [ppos, "*off", f_pos, loff_t, file offset]
tags: [linux-kernel, drivers, level-2, file-position, ripperdoc]
level: 2
status: learning
created: 2026-12-27
updated: 2026-12-27
related: ["[[file-operations-owner]]"]
sources: [include/linux/fs.h, fs/read_write.c]
---

# File position loff_t *ppos

## Summary
Every open file remembers how far it has read or written, in `file->f_pos`. The kernel passes your `read`/`write` a pointer to that position (`loff_t *ppos`, often named `off`). You start copying at `*ppos` and move `*ppos` forward by the bytes you copied. Without that, every `read()` starts at the same place.

## Analogy
A bookmark in a shared library book. The book is the bank's buffer, and each `open()` hands out a new bookmark. `dup()` and `fork()` give someone else a hand on the *same* bookmark.
- `*off += n` moves the bookmark.
- `off += n` moves your finger off the bookmark. The bookmark hasn't moved, so the next read starts on the same page.

## Key APIs
- `loff_t` (`linux/types.h`): signed 64-bit position.
- `file->f_pos` (`linux/fs.h`): the position, one per `struct file`.
- `ksys_read()` (`fs/read_write.c`): copies `f_pos` to a local, passes you its address, and stores it back if you return >= 0. So use `*ppos`, never `filp->f_pos`.

## How to use it
- Read: at or past the valid data, return 0. That's EOF.
- Write: at or past the capacity, return `-ENOSPC`.
- Settle `*ppos` first (O_APPEND), check it, and only then compute the space left.

```c
if (*ppos >= data_len)
	return 0;			/* EOF: this is what stops cat */
n = min_t(size_t, count, data_len - *ppos);
/* ... copy n bytes from buf + *ppos ... */
*ppos += n;
return n;
```

## Pitfalls
- `off += n` instead of `*off += n`: compiles with no warning, but only moves the function's own copy of the pointer (02-kbuf-chardev, 03-kbank-multi).
- A position that never advances makes `cat` loop forever, because `read()` never returns 0. Newlines in the data don't matter (12-27 quiz).
- Calling it "global": it's one per `open()`. Two opens are independent; `dup()`/`fork()` share.
- Computing `remaining` before the O_APPEND move: the bound is stale and the copy overflows the buffer (03-kbank-multi).

## Check yourself
> [!question]- A bank holds `abcdef`. `b = open()`, `c = dup(b)`, `d = open()`. Each reads 2 bytes, in that order. What do they get?
> `ab`, `cd`, `ab`. `b` and `c` share one position; `d` has its own.

> [!question]- `cat` never stops on your device. What do you check first?
> Whether `read` updates `*ppos` and returns 0 once `*ppos >= data_len`.
