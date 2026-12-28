---
title: Driver Dev Progress
source: "[[Driver Dev]]"
tags: [ripperdoc, jacked-in]
created: 2026-10-25
---

# Progress

## About me
- C experience: decent
- Kernel experience: has built and loaded simple modules; knows the basics
- Setup: Ubuntu VM (kernel 7.0.0-38-generic, gcc 15.2, coreutils are uutils, so `dd` behaves differently from GNU); this directory (on an Arch host, kernel 7.2.6-arch) is mounted into the VM at `/mnt/practice`. Build and load inside the VM. Kernel tree with checkpatch on the host: `~/kernel-dev/linux`. Hardware on hand: Raspberry Pi, ESP32 starter kit, 3D printer.
- Goals: contribute to the Linux kernel, specifically NVIDIA GPU drivers (nouveau/nova); long term, firmware for robots or rockets

## Current level
Level 3: Misc device and ring buffer. **04-kring-misc** started 2026-12-27: an empty module skeleton that builds. Moved up on 2026-12-27 by my choice, with two Level 2 concepts still at 2. **03-kbank-multi passed review on 2026-12-05** (124/124 in the VM, checkpatch 0/0, 0 critical / 0 major). Gate retest on 2026-12-27: 3/5, 2 partial. Element vs address and class/device are now 3; `.owner` and `loff_t *ppos` are at 2. The 04 gig works on both; retest them in the next quizzes.

## Weak spots
Top 3–5 concepts to focus on right now, each with one line on why.
- `loff_t *ppos`: 12-27 blamed a missing newline for the endless `cat` instead of `read()` never returning 0.
- `.owner` / module refcount: consequences right on 12-27, but miscounted references across `fork()` (4,4,4,2 for 2,2,2,1).
- Finishing the consequence: much better on 12-27, but Q3 and Q5 each left one asked-for result out.
- `printk` specifiers: rated 1; not tested since 11-18.

## Concept tracker
Rating: 1 = can't do it without help, 2 = shaky, 3 = OK with docs, 4 = solid, 5 = could teach it.

| Concept | Level | Rating | Last practiced | Last tested | Notes |
|---|---|---|---|---|---|
| module_init/module_exit, __init/__exit | 1 | 3 | 2026-12-27 | – | Used correctly in 01 and 04 |
| module_param / MODULE_PARM_DESC | 1 | 3 | 2026-12-27 | – | 03 draft passed descriptions as perms; fixed unaided. Copy-paste gave `size` two descriptions (gone by 11-28) 04: `uint` param and 0444 right; description not written yet |
| sysfs param permissions | 1 | 3 | 2026-10-24 | 2026-11-18 | Set perms right, but couldn't explain write-bypasses-validation / charp 0444 |
| pr_fmt + KBUILD_MODNAME, pr_info | 1 | 4 | 2026-11-08 | 2026-11-18 | Used correctly in 01 and 02; predicted the prefix right in quiz 11-18 |
| printk format specifiers | 1 | 1 | 2026-11-28 | 2026-11-18 | `%u` for signed `size` in 02; quiz 11-18 predicted `%u` of -1 prints `-1`; 11-28: `%ld` for `size_t` (→ `%zu`), missing `\n` on the success log |
| Failing init with an errno | 1 | 3 | 2026-11-19 | – | -EINVAL for a bad size in 02, correct; 03: range checks first missed lower bounds, then off by one (`< 0` let 0 through) |
| MODULE_LICENSE strings | 1 | 2 | 2026-12-27 | – | Confused with SPDX id ("GPL-2.0") 03 and 04: "GPL v2", valid |
| Kernel coding style / checkpatch | 1 | 2 | 2026-12-27 | – | 02: 17E/5W; 03: 0E/0W on 11-28 after several rounds. 12-05: `if ( ... )`, `flip -> f_flags`, mid-block declaration, trailing whitespace, then pulled a function `{` onto the signature line. Ends 0/0 every time, but only after checkpatch 12-27 (04): function `{` on the signature line again, twice |
| Reading build errors | 1 | 2 | 2026-11-08 | – | Couldn't read `gcc: not found` / Error 127 in the VM |
| Error unwinding with goto | 2 | 3 | 2026-12-05 | 2026-11-18 | Quiz 11-15: 1/3 bugs; quiz 11-18: found both. 03: label order, first-step and success returns right; loop unwinds needed hints (wrong label for buffers, devices not destroyed), then `while (i--)` correct. 12-05: all `fail_at` 1–5 pass in the VM; README Q2 answered exactly (i == 2, kbank1 then kbank0, size_t wrap harmless) |
| Teardown order (reverse of init) | 2 | 3 | 2026-12-05 | – | 02 needed repeated correction; 03 `kbank_exit` order right unaided (destroyed only one device at first) |
| ERR_PTR / IS_ERR / PTR_ERR | 2 | 3 | 2026-11-28 | 2026-11-15 | Used `!ptr` first in 02; 03: `IS_ERR`/`PTR_ERR` and `ERR_PTR(-ENODEV)` for fail_at 4/5 all right |
| cdev_init / cdev_add / cdev_del | 2 | 3 | 2026-11-28 | – | Forgot `cdev_add()` in 02; 03: right, including no `cdev_del` when `cdev_add` fails |
| class_create / device_create and destroy | 2 | 3 | 2026-11-28 | 2026-12-27 | /explain 11-19: partial. 03: one device named `kbuf`, then same devt for every device, name built with snprintf; correct after pointers [[struct-class]] Quiz 12-24 partial: knew no `/dev` node and the duplicate-name warning; missed `/proc/devices` + `mknod`, and that `insmod` fails with -EEXIST. Quiz 12-27: correct; `/proc/devices` + `mknod` and `insmod` "File exists" both right |
| alloc_chrdev_region / MAJOR / MINOR / MKDEV | 2 | 3 | 2026-11-28 | – | Misread the base minor as `10` in 02; 03: alloc args right; `MKDEV(MAJOR, MINOR + i)` right after a level-2 pointer |
| kzalloc / kcalloc / kfree | 2 | 3 | 2026-12-05 | – | 02/11-23 mistakes with sizes and args; 03: `kcalloc(nbanks, sizeof(*ctx.banks), ...)` and NULL checks right. 12-05 README Q5 correct unaided: overflow check + zeroing makes `kfree(NULL)` unwind safe |
| Array of structs: element access vs copies | 2 | 3 | 2026-12-05 | 2026-12-27 | 11-23: copied structs into `ctx.banks[i]` (level 4). 11-28: thought `ctx.banks[i]` was the address; given `&ctx.banks[i]` directly. 12-05: wrote `&ctx.banks[minor]` after a concept-only (level 1) explanation. Quiz this Quiz 12-24: right fix and dangling-stack reason, but hinted; missed that a copy loses `data_len` updates. Quiz 12-27: correct, no hint; lost `data_len` in a struct copy explained |
| file_operations .owner | 2 | 2 | 2026-12-05 | 2026-12-27 | Refcount / rmmod-refused tests pass in 02 and 03; never explained it in words (02 README Q3) Quiz 12-24: skipped. /explain check 12-27 partial: `rmmod` refused and why = right; counts 4,4,4,2 instead of 2,2,2,1 [[file-operations-owner]]. Quiz 12-27: correct, no hint; count 0, silent `rmmod`, oops, kernel pins before open |
| copy_to_user / copy_from_user | 2 | 3 | 2026-12-05 | – | 02: wrong function in write, swapped args. 12-05: both directions and arg order right unaided. README Q4 partial: knew the return = bytes NOT copied, didn't say what write returns |
| File position `loff_t *ppos` | 2 | 2 | 2026-12-05 | 2026-12-27 | `off` vs `*off` confusion three times; quiz 11-15: fixes right but framed it as local vs global; used bare `off` again in Q2; quiz 11-18: knew the infinite-loop symptom and one f_pos per open, but still said "global `*off`". 12-05: read/write `*off` all right, race comment says f_pos is per `struct file` (shared only via fork/dup/threads); one bare `off = data_len` in O_APPEND Quiz 12-24 partial: one position per open `struct file` (no "global"); wrote `off*` for `*off`. Quiz 12-27 partial: `dup` shares / `open` separates right; said `cat` loops because of no newline (it never gets 0) [[file-position-ppos]] |
| Read/write bounds clamping | 2 | 3 | 2026-12-05 | 2026-12-27 | Quiz 11-15: proposed `off >= room`, mispredicted the overflow; quiz 11-18: all correct (always-false `< 0`, overflow + returns count, `*off >= SIZE` then clamp). 12-05: backwards ternary (`remaining ? count > remaining : count`), read EOF vs `size`, read returned `count + copied`, write `remaining` before O_APPEND move; all fixed after hints. data_len growth rule right unaided Quiz 12-24 partial: `size` vs `data_len` EOF fix unaided; didn't say the wrapped `remaining` over-reads, or that stale `remaining` overflows by 404. Quiz 12-27 partial: stale `remaining` overflow and fix right; skipped the over-read on the next `cat` |
| open() flags: O_ACCMODE, O_TRUNC, O_APPEND, f_flags/f_mode | 2 | 3 | 2026-12-05 | 2026-11-18 | 02: needed help to get to O_ACCMODE; quiz 11-18: predicted all 4 cases of `& (O_WRONLY\|O_TRUNC)` and wrote the O_ACCMODE fix unaided. 12-05: O_ACCMODE/O_TRUNC in 03 open and `f_flags & O_APPEND` in write right unaided |
| nonseekable_open / NULL .llseek | 3 | 2 | 2026-11-08 | – | Knew the LDD3 rule; modern kernels: NULL llseek → -ESPIPE |
| Races on shared driver state | 5 | 2 | 2026-12-05 | – | Missed the `data_len` lost update in 02. 12-05: first comment vague ("different versions"); after guiding questions named shared fields, O_APPEND same-offset race and data_len shrink; demo first overflowed the bank. Knew a mutex fixes it and why reordering doesn't; told the lock must cover the whole read→update sequence and mutex not spinlock (copy_from_user sleeps) |
| Driver-wide vs per-device state | 2 | 3 | 2026-11-19 | – | 03: first put everything in one ctx; after one guiding question sorted all four fields correctly unaided; added `struct kbank_bank *banks` after a plain-words re-explanation |
| dev_t (value type) | 2 | 3 | 2026-11-28 | – | Declared `dev_t *` in ctx (11-19); 11-28: builds each bank's devt by value with MKDEV |
| Forced failures (`fail_at`) | 2 | 3 | 2026-12-05 | – | Needed three explanations, the last with an analogous snippet (door example); then implemented all five unaided |
| iminor / filp->private_data | 2 | 3 | 2026-12-05 | – | 12-05: needed a plain-words explanation (level 1, key-card analogy), then stored `&ctx.banks[minor]` and cast it back in read/write unaided. README Q1 right (minor nuance: read/write could use `file_inode()`) |

## Mistakes to revisit
Specific mistakes and misconceptions. Mark `[x]` when resolved (two correct quiz answers).
- [ ] 2026-10-24, 01-greeter-params: wrote `MODULE_LICENSE("GPL-2.0")` → SPDX ids go in the `// SPDX-License-Identifier:` comment; MODULE_LICENSE takes strings like "GPL" or "GPL v2"
- [ ] 2026-10-24, 01-greeter-params: brace placement and spacing errors flagged by checkpatch → function braces on their own line, `if (x) {` style, space after keywords
- [ ] 2026-10-24, 01-greeter-params: could not explain why writing a param via sysfs bypasses init-time validation → sysfs writes go straight to the variable via param ops; init's checks only run once at load
- [ ] 2026-10-24, 01-greeter-params: could not explain why a charp param should be 0444 → a sysfs write would free/replace the string under code that may be using it
- [ ] 2026-11-01, 02-kbuf-chardev: success path fell through into the cleanup labels, then `goto`'d into `class_destroy()` → success must return before the first label
- [ ] 2026-11-01, 02-kbuf-chardev: `goto` jumped to the label for the step that failed → jump to the label that undoes the last step that succeeded; the first step just returns
- [ ] 2026-11-01, 02-kbuf-chardev: after reordering setup, changed the `goto` targets but left the labels in the old order, which left a live cdev after a `class_create()` failure → a failing step runs everything below its label, so labels must be the exact reverse of setup
- [ ] 2026-11-01, 02-kbuf-chardev: `kzalloc()` failure returned directly after `alloc_chrdev_region()` had succeeded, leaking the device number → once anything has succeeded, unwind instead of returning
- [ ] 2026-11-01, 02-kbuf-chardev: checked `class_create()`/`device_create()` with `!ptr` → they return ERR_PTR, never NULL; use `IS_ERR()` and `PTR_ERR()`
- [ ] 2026-11-01, 02-kbuf-chardev: `ret` left at 0 on the `class_create()` failure path → a failure would have returned success; set `ret` before every `goto` (quiz correct 1/2: 11-18)
- [ ] 2026-11-01, 02-kbuf-chardev: `kfree(kbuf)` freed the class, then `kfree(&my_ctx.buf)` passed the address of the pointer field → pass the value `kzalloc()` returned; the compiler won't catch it because `kfree()` takes `const void *`
- [ ] 2026-11-01, 02-kbuf-chardev: `device_destroy()` ran after `class_destroy()` in `kbuf_exit` → the device goes first because it depends on the class
- [ ] 2026-11-01, 02-kbuf-chardev: `cdev_del()` missing from exit, then called on the `cdev_add()` failure path → always delete a live cdev at exit, but never one that was never added
- [ ] 2026-11-01, 02-kbuf-chardev: `ret = cdev_init(...)` → `cdev_init()` returns void; check signatures in `include/linux/cdev.h`
- [ ] 2026-11-01, 02-kbuf-chardev: passed `10` as the base minor to `alloc_chrdev_region()`, thinking of it as a device number → that argument is the first minor; use 0 for a single device
- [ ] 2026-11-08, 02-kbuf-chardev: `off += n`, then `flip += n`, then `buffer + off` in `kbuf_read` → `off` is the address of the position; read and write it with `*off`
- [x] 2026-11-08, 02-kbuf-chardev: `if ((data_len - count) < 0)` on `size_t` → unsigned subtraction never goes negative, it wraps; compare before subtracting (quiz correct 2/2: 11-15, 11-18)
- [ ] 2026-11-08, 02-kbuf-chardev: `int bytes_to_copy = count` → keep `size_t`; `int` can truncate or go negative
- [ ] 2026-11-08, 02-kbuf-chardev: `copy_to_user()` failure logged but read carried on, and returned `count` instead of bytes copied → return `-EFAULT` on any uncopied bytes; return what was actually copied
- [ ] 2026-11-08, 02-kbuf-chardev: checked `inode->i_mode == O_TRUNC` in open → open flags are in `filp->f_flags` (per open), i_mode is the node's type/permissions; flags are a bitmask, test with `&`
- [ ] 2026-11-08, 02-kbuf-chardev: `f_flags & (O_WRONLY | O_TRUNC)` as "both set", then `O_ACCMODE & O_WRONLY` → `&` with an OR'd mask means *any*; the access mode is a 2-bit field (RDONLY 0, WRONLY 1, RDWR 2), so mask the flags with O_ACCMODE and compare, or test `f_mode & FMODE_WRITE` (quiz correct 1/2: 11-18)
- [ ] 2026-11-08, 02-kbuf-chardev: thought O_TRUNC reset should only apply to write-only opens → "opened for writing" includes O_RDWR (e.g. `fopen("w+")`)
- [ ] 2026-11-08, 02-kbuf-chardev: `write` limited by `data_len` instead of the capacity `size` → read is bounded by valid data, write by room
- [ ] 2026-11-08, 02-kbuf-chardev: `sizeof(buffer)` as the buffer size → sizeof a `char *` is 8, computed at compile time; keep the allocation size yourself
- [ ] 2026-11-08, 02-kbuf-chardev: `remaining = size - count` in write → heap overflow when count > size (unsigned wrap); remaining depends on the position: `size - *off` (quiz correct 1/2: 11-18)
- [ ] 2026-11-08, 02-kbuf-chardev: used `copy_to_user()` in `write`, then `copy_from_user(ubuf, kbuf, n)` → destination first, like memcpy; `copy_from_user(to_kernel, from_user, n)`
- [ ] 2026-11-08, 02-kbuf-chardev: updated `data_len` with `-=`, `+= n`, then proposed `+= *off` → new data_len = max(old data_len, *off after the write); a write never shrinks it
- [ ] 2026-11-08, 02-kbuf-chardev: added `if (0 < *off) return -ENOSPC` → fails every second write on the same fd
- [ ] 2026-11-08, 02-kbuf-chardev: fixed checkpatch by moving *every* brace to its own line → only function definitions do that; `struct`, `if`, `for`, etc. keep `{` on the same line (12-27, 04: the opposite slip, function `{` on the signature line)
- [ ] 2026-11-08, 02-kbuf-chardev: printed signed `size` with `%u` → `%d` for int; `%u` for unsigned values like MAJOR()/MINOR() (repeated in quiz 11-18: predicted `%u` of -1 prints `-1`; it prints 4294967295)
- [ ] 2026-11-08, 02-kbuf-chardev: race comment said `data_len` "could differ per process" and that reading `ubuf` races → there is one shared `data_len`; the race is the check-then-set on it (lost update); `ubuf` is each process's own memory
- [ ] 2026-11-08, 02-kbuf-chardev: couldn't read `gcc: not found` / `Error 127` → find the first line saying *what* failed; 127 = command not found (a missing tool, not your code)
- [ ] 2026-11-15, quiz: described `off` vs `*off` as "local vs global" → it's pointer vs pointee; `*off` is the `f_pos` of this open file (one per `struct file`, not global) (repeated 11-18: "global `*off`"; the follow-up "moves the pointer, f_pos unchanged" was correct) (quiz correct 1/2: 12-24)
- [ ] 2026-11-15, quiz: didn't know the symptom of a position that never advances → `cat` loops forever (never gets EOF/0) (quiz correct 1/2: 11-18)
- [ ] 2026-11-15, quiz: proposed `if (off >= room)` as a write bounds check → bare pointer again, and compares position with room; correct: `if (*off >= size) return -ENOSPC;` then `count = min_t(size_t, count, size - *off)` (quiz correct 1/2: 11-18)
- [ ] 2026-11-15, quiz: predicted the unchecked write "keeps writing / returns garbage" → copies exactly `count` bytes past the end (heap overflow) and returns `count` as if it succeeded (quiz correct 1/2: 11-18)
- [ ] 2026-11-15, quiz: missed `goto err_region` on `alloc_chrdev_region()` failure and an unset `ret` on `class_create()` failure (both repeats of 11-01 items; `ret = 0` → init "succeeds", rmmod double-frees); also forgot `ret = -ENOMEM` before the kzalloc goto (quiz correct 1/2 for unset `ret`: 11-18)
- [ ] 2026-11-18, quiz: said a read with no position update prints "count bytes" each time → it returns `min(count, data_len - *off)`, so `cat` prints the 10 valid bytes over and over
- [ ] 2026-11-19, 03-kbank-multi: declared `dev_t *kbank_dev` in ctx → `dev_t` is a plain integer; store the value and pass `&ctx.devt` (a NULL pointer field would make `alloc_chrdev_region()` write to address 0 → oops)
- [ ] 2026-11-19, 03-kbank-multi: put cdev/dev_t and buffer/data_len in one struct to be made `nbanks` times → driver-wide state (one copy) vs per-bank state (array via one `kcalloc`, buffers in a loop)
- [ ] 2026-11-19, 03-kbank-multi: missing `;` after a struct definition → struct definitions are declarations; the error appears on the *next* line
- [ ] 2026-11-19, 03-kbank-multi: param range checks tested only the upper bound, then used `< 0` for 1-based ranges → `nbanks=0`/`size=0` slipped through; check both ends, `<= 0` for ranges starting at 1
- [ ] 2026-11-19, 03-kbank-multi: put every `if` `{` on its own line after fixing the structs → only function definitions do that (repeat of 11-08)
- [ ] 2026-11-19, /explain struct-class: didn't say `/sys/class` and `/dev` stay empty without class/device → cdev = works, class/device = visible; MAJOR is found in `/proc/devices` (12-24: knew no `/dev` node appears; still missed `/proc/devices`) (quiz correct 1/2: 12-27)
- [ ] 2026-11-23, 03-kbank-multi: `sizeof(*kbank_bank)` → `kbank_bank` is a struct tag, not a variable; use `sizeof(struct kbank_bank)` or (preferred) `sizeof(*ctx.banks)`
- [ ] 2026-11-23, 03-kbank-multi: `kzalloc(nbanks * sizeof(...))` for an array → `kcalloc(n, size, flags)` checks the multiplication for overflow (README Q5 still unanswered)
- [ ] 2026-11-23, 03-kbank-multi: buffer loop wrote `ctx[i] = kzalloc(sizeof(struct kbank_bank, GFP_KERNEL))` → `ctx` is one struct, the array is `ctx.banks`; the buffer is `size` bytes; flags go outside `sizeof`
- [ ] 2026-11-23, 03-kbank-multi: built a local `struct kbank_bank bank;` and assigned it to `ctx.banks[i]` (twice) → uninitialized stack fields overwrite kcalloc's zeroes (garbage `data_len`/`buffer`); write the element's field directly
- [ ] 2026-11-23, 03-kbank-multi: `kzalloc`'d a new struct per bank and copied `*bank` into the array → leaks `nbanks` structs, NULL deref if it fails; the structs already exist after `kcalloc`
- [ ] 2026-11-23, 03-kbank-multi: set `data_len = size` for a new bank → `size` is capacity, `data_len` is bytes written; a new bank is 0 (repeat of the 11-08 capacity vs data confusion)
- [ ] 2026-11-23, 03-kbank-multi: checked `if (ret)` after the array kzalloc → check the returned pointer; `ret` still held step 1's result (fixed after a hint)
- [ ] 2026-11-23, 03-kbank-multi: loop counter declared in `for (... i ...)` → the unwind label needs `i`, so declare it at the top of `kbank_init`; `size_t i` breaks a `for (--i; i >= 0; i--)` unwind (switched to `int`, scope still open)
- [ ] 2026-11-18, quiz: described a leaked class only as "leaks memory" → the class name stays registered, so the next `class_create()` fails with -EEXIST and you can't reload
- [ ] 2026-11-28, 03-kbank-multi: buffer loop had no NULL check, then its failure path jumped to `err_free_banks`, below the buffer-freeing loop → buffers `0..i-1` leak; jump to the label that frees what already succeeded (fixed)
- [ ] 2026-11-28, 03-kbank-multi: passed `ctx.kbank_dev` to every `device_create()` → same devt for each device, so the second fails with -EEXIST; use `MKDEV(MAJOR(base), MINOR(base) + i)` (fixed) (12-24: knew the duplicate-name warning, not that `insmod` fails) (quiz correct 1/2: 12-27)
- [ ] 2026-11-28, 03-kbank-multi: created/destroyed only one device, and the loop's failure path went straight to `class_destroy()` → destroy devices `0..i-1` first (`while (i--)`), and loop in exit too (fixed)
- [ ] 2026-11-28, 03-kbank-multi: built the device name with `strlen`/`snprintf` and passed it as the format, with `%ld` for `size_t` → `device_create()` takes a printf format plus args; `size_t` is `%zu` (fixed)
- [ ] 2026-11-28, 03-kbank-multi: success log missing `)` and `\n` → end every printk with `\n`; without it the line stays open (fixed)
- [ ] 2026-11-28, 03-kbank-multi: declared a second `i` in a `for` that hid the outer one needed by the unwind → one `i` at the top of the function (fixed)
- [ ] 2026-11-28, 03-kbank-multi: thought `ctx.banks[i]` is the element's address → it's the struct itself; the address is `&ctx.banks[i]`, and a local copy would dangle after `open` returns (12-24: correct but hinted, not counted) (quiz correct 1/2: 12-27)

- [ ] 2026-12-05, 03-kbank-multi: read's min was `remaining ? count > remaining : count` → that yields 0/1 (or `count` when nothing is left); smaller of two is `count > remaining ? remaining : count` or `min_t(size_t, count, remaining)`
- [ ] 2026-12-05, 03-kbank-multi: read EOF check `*off >= size` → reads stop at valid data, `*off >= data_len`; with `size`, a truncated bank lets `remaining` wrap and `copy_to_user` read past the buffer (repeat of capacity vs data_len) (quiz correct 1/2: 12-24)
- [ ] 2026-12-05, 03-kbank-multi: read did `count += bytes_to_copy; return count;` → return only the bytes copied (repeat of 11-08)
- [ ] 2026-12-05, 03-kbank-multi: O_APPEND wrote `off = data_len` → `*off = data_len`; assigning an int to a pointer is an error in GCC 14+, and would oops on the next `*off` (repeat of 11-08)
- [ ] 2026-12-05, 03-kbank-multi: write computed `remaining = size - *off` at the top, before the O_APPEND move → stale bound: fresh fd, data_len 4000, 500-byte append overflows by 404 bytes; compute derived values after the position is final and checked (needed two prompts) (12-24: got `n` = 500, missed the overflow) (quiz correct 1/2: 12-27)
- [ ] 2026-12-05, 03-kbank-multi: race comment said writers "get different versions" of the data → there's one shared `data_len`; both read the *same* stale value (repeat of the 02 "differs per process" idea)
- [ ] 2026-12-05, 03-kbank-multi: race demo appended 18,000 bytes into a 4096-byte bank → ENOSPC alone makes the count low; size a race test so only the race can explain the result
- [ ] 2026-12-05, 03-kbank-multi: README Q4 said what `copy_from_user()` returning 5 means but not what `write` returns → it returns -EFAULT (nothing reported written even though some bytes landed); answer still owed
- [ ] 2026-12-24, quiz: skipped what happens on `rmmod` with an open fd and no `.owner` → `rmmod` succeeds, the next `read()` jumps into freed code (oops); `.owner = THIS_MODULE` makes open take a module reference, dropped on the final close (quiz correct 1/2: 12-27)
- [ ] 2026-12-27, /explain file-operations-owner: two opens, fork, parent exit, `close(3)` → said counts 4,4,4,2 (then "count is 1") → one reference per `struct file`: 2,2,2,1; fork shares the files, and a file is released only when its last fd closes
- [ ] 2026-12-27, quiz: said `cat` repeats forever "since data contains no newline" → `*off` never advances, so `read()` never returns 0 (EOF); content is irrelevant
- [ ] 2026-12-27, quiz: got `data_len` = 4102 in a 4096-byte bank but not the effect → read trusts `data_len`, so the next `cat` copies 6 bytes past the buffer

## Quiz log
| Date | Topic | Score | Missed concepts |
|---|---|---|---|
| 2026-11-15 | [[2026-11-15-quick-1]] (quick) | 0/3 (3 partial) | loff_t *ppos, bounds/unsigned math, goto unwind (first-step return, set `ret` before goto) |
| 2026-11-18 | [[2026-11-18-quiz-1]] (quiz) | 3/5 (2 partial) | printk `%u` on signed int, `off`/`*off` still called "global" |
| 2026-12-24 | [[2026-12-24-quiz-1]] (quiz) | 1/5 (3 partial) | .owner (skipped), class/device consequences, `size` vs `data_len` over-read, stale `remaining` |
| 2026-12-27 | [[2026-12-27-quiz-1]] (quiz) | 3/5 (2 partial) | `*ppos` (why `cat` never ends), over-read from an oversized `data_len` |

## Session log
### 2026-10-24: 01-greeter-params
- Status: done (functionally, 19/19 tests); checkpatch cleanup skipped
- Highest help level: 2
- Got comfortable with: module_param/MODULE_PARM_DESC, sysfs param perms, pr_fmt + KBUILD_MODNAME, failing init with -EINVAL, __init/__exit
- Struggled with: exact string matching, valid MODULE_LICENSE values, kernel brace/spacing style; never answered README questions 2-3 (sysfs write bypasses validation; why charp is 0444)
- Review findings: not recorded (checkpatch: 15 errors)
- Next: 02-kbuf-chardev (alloc_chrdev_region, cdev, class/device, read/write with copy_*_user, goto unwind)

### 2026-10-30: 02-kbuf-chardev
- Status: in progress; no exercise work or review this session
- Highest help level: none
- Next: continue 02-kbuf-chardev on the weekend of 2026-10-31

### 2026-11-01: 02-kbuf-chardev
- Status: in progress; `kbuf_init` and `kbuf_exit` finished and look correct on read-through, but not built or run yet. `read`/`write`/`open` are still stubs.
- Highest help level: 2 (for: goto unwind, ERR_PTR, teardown order, cdev API). No edits to my file, but the chat guidance on `goto` targets and exit order got specific, close to level 4, so treat the unwind as not yet independent.
- Got comfortable with: checking `kzalloc()`, saving and returning `alloc_chrdev_region()`'s result, `MAJOR()`/`MINOR()`, `.owner = THIS_MODULE`, and using the label mirror once the rule clicked
- Struggled with: goto unwind targets and label order, success path running cleanup, `IS_ERR()` vs `!ptr`, `kfree()` argument, exit order (see "Mistakes to revisit" for specifics)
- Review findings: no formal review yet. Issues caught during line-by-line checks are all fixed and listed in "Mistakes to revisit".

### 2026-11-08: 02-kbuf-chardev
- Status: done by my choice, not a formal pass. 38/38 tests pass in the VM; no critical findings. Left open: checkpatch 17E/5W, race comment incomplete (missing the `data_len` lost update, comment placed between `if` and `{`), README questions 1–4 unanswered.
- Highest help level: 2 (for: open flags, pointing to `fcntl.h`/`FMODE_WRITE`/`O_ACCMODE`; `copy_from_user` signature). The `data_len` growth rule was spelled out in words (effectively level 4). No edits to `kbuf.c`. Tutor fixed two bugs in `test.sh` (taint notices broke the load-message check; uutils `dd` seeks the output).
- Got comfortable with: EOF return in read, clamping to the smaller of count and remaining, `-EFAULT` handling, `-ENOSPC`, `nonseekable_open`, building in the VM
- Struggled with: `off` vs `*off`, unsigned arithmetic and bounds, open-flag bit logic, write limit and data_len rule, copy direction/arg order, brace rule, identifying the race (see "Mistakes to revisit")
- Review findings: critical 0, major 2 (checkpatch not 0/0; race comment incomplete), minor 3 (`%u` for signed size, now fixed; `pr_err` on user-triggerable -EFAULT; `unlikely()` in init), style 1 (naming: class global `kbuf`, `flip`, literal "kbuf" vs DEVICE_NAME)
- Next: 03-kbank-multi (Level 2 repeat): several devices from one driver, per-bank buffers through `filp->private_data`, `O_APPEND`, and a `fail_at` param that forces every init failure so each unwind path is tested, including partially completed loops. Re-tests `*ppos`, bounds, the data_len rule (`<>` overwrite test), copy direction, ERR_PTR, teardown order, checkpatch 0/0, and the race comment. Quiz Level 2 concepts soon. (A Level 3 exercise, 03-kring-misc, was drafted and then removed at my request.)

### 2026-11-15: quiz only (03-kbank-multi not started)
- Status: no exercise work; `03-kbank-multi/kbank.c` still empty. Took `/quiz quick`: 0/3, all partial ([[2026-11-15-quick-1]]).
- Highest help level: none (quiz only)
- Got comfortable with: `size_t` can't go negative; kzalloc failure after a region is allocated must unwind; label order (reverse of setup) was correct
- Struggled with: called `off` vs `*off` "local vs global"; reused a bare `off` in a bounds check; mispredicted the overflow's result; missed the first-step `goto` and an unset `ret` in an unwind
- Review findings: none (no code reviewed)
- Other: CLAUDE.md now saves every quiz to `Quizzes/YYYY-MM-DD-<variant>-<n>.md`
- Next: **start the session with another quiz** (I said I'd want one). Target goto unwind (set `ret`, first-step return), `*off`, and compare-before-subtract; rotate in other weak spots (O_ACCMODE, copy direction, races) for variety. Then start 03-kbank-multi with `kbank_init` and its unwind, written without help.

### 2026-11-18: quiz, then 03-kbank-multi
- Status: in progress. Took `/quiz`: 3/5, 2 partial ([[2026-11-18-quiz-1]]). Big improvement over 11-15 (0/3). Then started `03-kbank-multi/kbank.c` with a skeleton only: includes, `pr_fmt`, the three params, an empty `struct kbank_ctx`, and empty `kbank_init`/`kbank_exit`. Not built yet; ending the session to finish later.
- Highest help level: none
- Got comfortable with: goto unwind bugs (unset `ret`, wrong label), compare-before-subtract and the overflow result, O_ACCMODE bit logic
- Struggled with: `%u` for a signed int (repeat); still calls `*off` "global"
- Draft notes (unreviewed, not yet counted as mistakes; let the first build/checkpatch surface them and see whether I can read the errors myself):
  - `pr_fmt` uses `DBUILD_MODNAME` (typo for `KBUILD_MODNAME`)
  - `module_param()` was given description strings as its third argument → that argument is the sysfs permissions (e.g. 0444); descriptions go in `MODULE_PARM_DESC()`
  - `kbank_init` declared `void` → module init must return `int` (0 or -errno), which the unwind needs anyway
  - `struct kbank_ctx\n{` puts the brace on its own line (the brace-rule weak spot again); `static int fail_at = 0;` (checkpatch: don't initialise statics to 0); `struct kbank_ctx ctx;` is not `static`
  - Not written yet: `module_init`/`module_exit`, `MODULE_LICENSE`, fops, the unwind
- Next: resume `kbank.c`. Build early and read the first error myself before asking. Then write `kbank_init` and its unwind without help, and run the `fail_at` tests.

### 2026-11-19: 03-kbank-multi
- Status: in progress. `kbank.c` builds-ready (not yet built in the VM this session): license/params/descriptions, `struct kbank_ctx` (`dev_t`, `banks` pointer, cdev) and `struct kbank_bank` (`data_len`, `buffer`), param validation, step 1 `alloc_chrdev_region()`. checkpatch 0E/0W. `kbank_exit` still only logs (no `unregister_chrdev_region()`, log text should be exactly `unregistered`).
- Highest help level: 2 (for: what "one `alloc_chrdev_region()` for nbanks minors" means; pointer to `kcalloc`/`kdev_t.h`). Struct layout was guided by questions (level 1), the `banks` array pointer re-explained in plain words.
- Got comfortable with: fixing last session's draft issues unaided (`KBUILD_MODNAME`, `module_param` perms, `int` init); first step returns directly; correct `alloc_chrdev_region()` args; sorting driver-wide vs per-bank fields
- Struggled with: `dev_t *` vs `dev_t`; one-struct-for-everything layout; missing struct `;`; range lower bounds (twice); if-brace placement (repeat). /explain struct class: check question partial. New note: [[struct-class]].
- Review findings: none formal (mid-exercise checks only; all items fixed except `kbank_exit`)
- Next: add `unregister_chrdev_region()` + exact `unregistered` log to exit; build in the VM and read the first error/warning myself. Then step 2: `kcalloc` the bank array (answer README's "why kcalloc over kmalloc(n*size)"), buffer loop, and its partial-loop unwind; test `fail_at=1` and `fail_at=2`.

### 2026-11-23: 03-kbank-multi
- Status: in progress. Step 2's allocations are now correct: `ctx.banks = kcalloc(nbanks, sizeof(struct kbank_bank), GFP_KERNEL)` with a NULL check → `goto err_unregister_chrdev`, and a loop doing `ctx.banks[i].buffer = kzalloc(size, GFP_KERNEL)`. Not built this session.
- Highest help level: 4 (for: array element access; I gave the exact loop line after three wrong attempts). Level 2 for `kcalloc`/`sizeof` form.
- Got comfortable with: the loop count = `nbanks` (same as the minors); `kcalloc` for the array; switching the loop counter to `int`; setting `ret = -ENOMEM` before the goto
- Struggled with: `sizeof` on a struct tag; filling an array element (stack copy, extra heap struct, stack copy again); capacity vs `data_len`; a step-1 regression (swapped messages, returned `-ENOMEM` instead of `ret`, fixed)
- Still open in `kbank_init`: line 77 sets `data_len = 0` (harmless, redundant after kcalloc); a leftover `if (ret)` block after the loop; **success path falls through into `err_unregister_chrdev`** (repeat of 11-01: success must return before the first label); `i` declared inside the `for`
- Review findings: none formal (mid-exercise checks)
- Next: NULL check + `fail_at` 1/2 in step 2, move `i` to the top, write the partial-loop unwind (free buffers `0..i-1`, then the array, then the region) and return before the labels on success. Build in the VM and test `fail_at=1`/`2`. A quick quiz on "array element vs copy" and unwind order would be good warm-up.

### 2026-11-28: 03-kbank-multi
- Status: in progress. `kbank_init`/`kbank_exit` finished on read-through (steps 1–6, `fail_at` 1–5, unwinds, exact logs), checkpatch 0E/0W at 21:12. `open` started afterwards: `iminor()` is called but the unfinished line `ctx.banks[minor]` has no `;`, so the file doesn't compile as saved. `read`/`write` still stubs. I reported no VM results, and there is no `test_output.txt`.
- Highest help level: 4 in effect (for: `&ctx.banks[i]` and reading `private_data` back, given as a direct answer). Level 2 for MKDEV and `iminor()`; `fail_at` took three explanations, the last with an analogous snippet. No edits to `kbank.c`.
- Got comfortable with: label order, setting `ret` before `goto`, success returning before the labels, IS_ERR/ERR_PTR, exit order, skipping `cdev_del` when `cdev_add` fails, `while (i--)` unwind, all five `fail_at` values once it clicked
- Struggled with: what `fail_at` is for; per-device devt; loop unwind targets (both loops); element vs element address; whitespace and log details
- Review findings: no formal review (mid-exercise checks): critical 1 (unchecked `kzalloc`, fixed), major 6 (single misnamed device, `fail_at` unused, success/unload logs, same devt for every device, devices left on failure, buffer leak on failure; all fixed). Left, minor: `unlikely()` in init, redundant `data_len = 0`, class variable named `kbank`, `for (; i < nbanks; ...)` in exit.
- Next: finish `open` (store the bank's address, then the O_TRUNC rule) unaided. Run the `fail_at` 1–5 loop in the VM if not done, each failure followed by a normal load. Then `read`, `write`, and the race comment. Answer README Q2 (cleanup order with `nbanks=3 fail_at=5`), asked several times and still unanswered. Warm-up: `/quiz quick` on element vs address and loop unwinds.

### 2026-12-05: 03-kbank-multi
- Status: **done, passed review.** 124/124 in the VM (the 7 earlier failures were a test.sh bug: kmod's insmod prints EINVAL as "Invalid parameters"; tutor fixed test.sh), checkpatch 0/0. All `fail_at` 1–5 unwinds verified in the VM for the first time.
- Highest help level: 2 (for: min of two values, pointing at the kernel macro). Everything else was level 1 (what `open`/`private_data` are for; guiding questions on bugs). No edits to `kbank.c`.
- Got comfortable with: storing/reading back `private_data`, `copy_from_user` direction, data_len growth rule, O_TRUNC/O_APPEND flags, unwind order (README Q2 exact), kcalloc reasons, naming the races and why a mutex fixes them
- Struggled with: backwards ternary, `size` vs `data_len` in read's EOF check, read return value, bare `off` in O_APPEND, stale `remaining` before the append move, vague first race comment and an overflowing demo, checkpatch rounds (see "Mistakes to revisit")
- Review findings: critical 0, major 0, minor 5 (`unlikely()` in init; redundant `data_len = 0`; `iminor()` without subtracting the base minor; read computes `remaining` before the EOF check; `i` is `size_t` in init but `int` in exit with `for (; ...)`), style 3 (class variable `kbank` and literal "kbank" vs DEVICE_NAME; `flip`/casts from `void *`; double space in `buffer +  *off`, inconsistent message capitals). README answers saved (Q3–Q5 are numbered 1–3, needs renumbering); Q4 follow-up still owed.
- Stretch goal suggested: per-bank cdevs with `container_of(inode->i_cdev, ...)`
- Next: `/quiz` gating Level 3: element vs address, `*off`, `size` vs `data_len`, class/device, `.owner`. If ratings reach 3, start Level 3 (miscdevice + ring buffer). Unexplained: `-ENOMEM` init failures log twice (strace suggested).

### 2026-12-24: quiz only (Level 3 gate)
- Status: no exercise work. Took `/quiz`: 1/5, 3 partial, 1 skipped ([[2026-12-24-quiz-1]]). Gate not passed.
- Highest help level: none (quiz only; one hint, on element vs address)
- Got comfortable with: read EOF uses `data_len` (fixed unaided); one file position per open; no `/dev` node without `device_create()`
- Struggled with: `.owner` (skipped); stating what a bug leads to; finding the major by hand
- Review findings: none (no code reviewed)
- Next: `/explain` `.owner` and the module refcount, then retest `.owner`, class/device, `*off` and element vs address without hints. Still owed: 03 README Q4 follow-up.

### 2026-12-27: quiz only (Level 3 gate retest)
- Status: no exercise work. `/explain` `.owner` check question: partial. Took `/quiz`: 3/5, 2 partial ([[2026-12-27-quiz-1]]), up from 1/5. Gate still closed on two concepts.
- Highest help level: none (Q3 reworded once, no hints)
- Got comfortable with: struct copy vs pointer, finding the major and `mknod`, duplicate devt → `insmod` fails, `.owner` consequences, stale `remaining`
- Struggled with: reference counts across `fork()`; why `cat` stops; effect of `data_len` > `size`
- Review findings: none (no code reviewed)
- Other: chose to move to Level 3 without the retest. New note [[file-position-ppos]]; analogy added to [[file-operations-owner]] and to the notes template in CLAUDE.md.
- Next: assign the first Level 3 gig (miscdevice + ring buffer), exercising `*ppos` and `.owner`; retest both in a later quiz. Still owed: 03 README Q4 follow-up.

### 2026-12-27: 04-kring-misc
- Status: in-progress. `kring.c` builds: includes, license, `size` param (uint, 0444), empty init/exit. Stopped there (tired)
- Highest help level: none
- Got comfortable with: module skeleton and `module_param`, no help asked for; valid `MODULE_LICENSE` string
- Struggled with: function `{` on the signature line again (checkpatch 2E/0W)
- Review findings: none (not reviewed, work in progress)
- Targets: `*ppos` (position ≠ array index, `llseek`), `.owner` (refcount across `fork()`), printk specifiers (`%d`, `%u`, `%zu`, `%llu`)
- Next: state struct with the `struct miscdevice` inside, `size` check, buffer, `misc_register()`, and the undo in exit; also `pr_fmt`, `MODULE_PARM_DESC`, `miscdevice.h`. Then `write`, `read`, `llseek`, and `./test.sh` in the VM (`make clean` first). The tests haven't been run on a real module yet, so suspect them too if a failure makes no sense. Still owed: 03 README Q4 follow-up.
