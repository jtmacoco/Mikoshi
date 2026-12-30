---
source: "[[Mikoshi/Ripperdoc/Linux/Linux|Linux]]"
tags:
  - ripperdoc
  - linux
  - jacked-in
created: 2026-11-17
---

# Linux Quiz

Adaptive command-line practice. Claude follows [[Mikoshi/Ripperdoc/Linux/CLAUDE|CLAUDE.md]] to run sessions and updates this note after each one.
Say **"jack in"** to start.

---

## Current Status

Two tracks, leveled independently.

| Field | Main Track | Kernel Track |
|---|---|---|
| Current level | 5 — Fixer | K1 — Ripper |
| Sessions at this level | 4 | 0 |
| Streak (≥80%) | 0 | 0 |
| Streak (<50%) | 0 | 0 |
| ⚡ Preview hits at level | 0 | 0 |
| Total sessions | 38 | 0 |
| Last session | 2026-12-30 (78%) | — |

| Say | Runs |
|---|---|
| "jack in" | Main track |
| "jack in kernel" | Kernel track |
| "jack in mixed" | 5 main + 5 kernel, each at its own level |
| "jack in make" / "jack in cmake" | Kernel track, that topic only, at my current K level |

---

## Review Queue

Commands/concepts I missed. An item clears after 2 ✅ in separate sessions.

| Command / Concept | Track | Level | Times missed | ✅ since | Last seen |
|---|---|---|---|---|---|
| `[ $# -ne 1 ]` / `[[ -d $1 ]]` guard + `exit 1` (`$# -ne 1` = not exactly one arg, `-n "$1"` is the opposite; `return` only in functions; close every `"`; quote `"$1"` inside `[ ]`; `! -b` = not a block device) | Main | 4 | 10 | 1 | 2026-12-30 |
| `find . -name '*.tmp' -exec rm {} \;` (`-name` before the pattern, `{}` = each file, `\;` ends it; `+` batches) | Main | 5 | 7 | 1 | 2026-12-30 |
| `sed -i 's/old/new/g' file` (script in quotes first, file last; `s` needs all three `/`; `g` = every match; `-i` = edit in place; a typo in `old` changes nothing and gives no error) | Main | 5 | 5 | 0 | 2026-12-30 |
| `greet() { …; return 1; }` functions (unparked 2026-12-22; empty `()`, body in `{ }`, args are `$1`…; status = last command, and `echo` succeeds, so `return 1` to report failure; close every `if` with `fi`; quote `"$1"`) | Main | 4 | 4 | 0 | 2026-12-30 |
| `cp file{,.bak}` (unparked 2026-12-21; brace expansion: `{,.bak}` → `file file.bak`; `mv file{.bak,}` restores) | Main | 5 | 4 | 1 | 2026-12-30 |
| `sed '/^#/d' file` / `sed '/^debug/s/a/b/' file` (`/pattern/` picks lines; `^` = only at the start, without it the pattern matches anywhere; `d` deletes the line; every other line still prints; file name last) | Main | 5 | 2 | 1 | 2026-12-30 |
| `set -euo pipefail` (`-e` = stop on a failure, `-u` = stop on an unset variable, before the command runs, `pipefail` = a pipe fails if any part fails) | Main | 5 | 2 | 0 | 2026-12-30 |
| `*/10 * * * *` cron steps (`*/10` = every 10 minutes; plain `10` = at minute 10, once an hour; exactly five fields, then the command: `45 18 * * 1-5 cmd`) | Main | 5 | 2 | 0 | 2026-12-30 |
| `awk 'cond {action}'` (runs on every line; `$2` = column 2; `$1 == "root"` picks lines; `END {…}` runs once, after the last line; single quotes so the shell leaves `$2` alone) | Main | 5 | 2 | 0 | 2026-12-27 |
| `cat > file <<EOF … EOF` here-doc (lines up to `EOF` are copied as text, no `set`; `$ver` expands; closing `EOF` alone, unindented; `<<'EOF'` = no expansion) | Main | 5 | 2 | 0 | 2026-12-27 |
| `uptime` (time up + load averages; no `-a`, `-p` = pretty; `uname` = kernel info) | Main | 3 | 2 | 0 | 2026-12-06 |
| `hostname` (machine name; `whoami` = user name; plain `uname` = `Linux`) | Main | 3 | 2 | 0 | 2026-12-03 |
| `bash -x script.sh` (prints each command with a `+` before running it; `set -x` / `set +x` trace only part of a script) | Main | 6 | 1 | 1 | 2026-12-30 |
| `time cmd` (how long a command takes; `real` = wall-clock time; not `timer`) | Main | 6 | 1 | 0 | 2026-12-30 |
| `timeout 30 cmd` (kill it after 30 seconds; exit status 124; `watch -n 5 cmd` = rerun every 5 seconds) | Main | 6 | 1 | 1 | 2026-12-29 |

### Parked

Out of the queue because it hit the 15-item cap. Not quizzed, not cleared. Most-missed come back first when there's room.

| Command / Concept | Track | Level | Times missed | ✅ since | Last seen | Parked |
|---|---|---|---|---|---|---|
| `whatis` (one-line man page summary) | Main | 1 | 1 | 1 | 2026-11-18 | 2026-11-21 |
| `touch` on existing file (updates timestamp only) | Main | 1 | 1 | 1 | 2026-11-18 | 2026-11-21 |
| `>>` append vs `>` overwrite | Main | 2 | 1 | 1 | 2026-11-18 | 2026-11-27 |
| `ls -A` (hidden, minus `.` `..`) | Main | 1 | 1 | 1 | 2026-11-18 | 2026-11-27 |
| `grep -rn` (`-r` recursive, `-n` line numbers) | Main | 2 | 1 | 1 | 2026-11-20 | 2026-11-28 |
| `grep -c` (count matching lines; `-n` = line numbers) | Main | 2 | 1 | 1 | 2026-11-24 | 2026-11-30 |
| `2> file` (stderr only; stdout stays on screen) | Main | 2 | 1 | 1 | 2026-11-24 | 2026-11-30 |
| `grep -iE 'a\|b'` (`-E` for `\|` = or; one pair of quotes) | Main | 2 | 1 | 1 | 2026-11-25 | 2026-11-30 |
| `export VAR=val` (child processes only see exported vars) | Main | 3 | 1 | 1 | 2026-11-28 | 2026-12-01 |
| `sort -o f f` (`> f` truncates before the command reads it) | Main | 2 | 1 | 1 | 2026-11-26 | 2026-12-01 |
| `rm -i` (prompt before each delete) | Main | 1 | 1 | 1 | 2026-11-18 | 2026-12-02 |
| `cmd --help \| grep` / `man` `/word` to find a flag (`ls -S`) | Main | 1 | 1 | 0 | 2026-11-18 | 2026-12-03 |
| `id` (user ID and groups) | Main | 3 | 1 | 1 | 2026-12-01 | 2026-12-06 |
| `uname -a` / `uname -r` (kernel version, architecture) | Main | 3 | 1 | 1 | 2026-12-01 | 2026-12-07 |
| `bg` (resume a suspended job in the background; `&` only at launch) | Main | 3 | 1 | 1 | 2026-12-01 | 2026-12-07 |
| `free -h` (RAM; `df -h` = disk) | Main | 3 | 1 | 1 | 2026-12-02 | 2026-12-07 |
| `chown user:group file` (file name goes last) | Main | 3 | 1 | 1 | 2026-12-02 | 2026-12-07 |
| `tar -czf out.tar.gz dir/` (archive name right after `f`; no `-r`, tar recurses on its own) | Main | 3 | 1 | 1 | 2026-12-05 | 2026-12-08 |
| `'$var'` literal vs `"$var"` expands (single quotes never expand) | Main | 4 | 1 | 1 | 2026-12-06 | 2026-12-08 |
| `"$i"` / `"${i}"` loop variable (not `{$i}`; `$1` = first script arg) | Main | 4 | 1 | 1 | 2026-12-26 | 2026-12-27 |
| `tar -tf file.tar.gz` (`-t` = list contents; `-f` = file name comes next) | Main | 3 | 1 | 0 | 2026-11-28 | 2026-12-27 |
| `grep -v '^$'` (`^` = line start, `$` = line end, so `^$` = empty line) | Main | 2 | 1 | 0 | 2026-11-26 | 2026-12-27 |
| `diff <(cmd1) <(cmd2)` (process substitution: `<(cmd)` stands in for a file with the command's output) | Main | 5 | 1 | 0 | 2026-12-27 | 2026-12-28 |
| `${f##*/}` / `${f%.*}` / `${var:-default}` (`#` cuts from the front, `%` from the end; `:-` = default if unset or empty) | Main | 6 | 1 | 0 | 2026-12-27 | 2026-12-28 |
| `cmd > /dev/null` (hides normal output, errors still show; `&>` hides both; `if` only needs the exit status) | Main | 2 | 1 | 0 | 2026-12-26 | 2026-12-28 |
| `src/` vs `/src` (leading `/` = from the root of the disk; no slash = from the current folder) | Main | 1 | 1 | 0 | 2026-12-26 | 2026-12-28 |
| `find … -print0 \| xargs -0 cmd` (`xargs` splits on spaces and newlines; `-print0` / `-0` use NUL instead, so names with spaces survive) | Main | 5 | 1 | 0 | 2026-12-27 | 2026-12-30 |

---

## Syllabus

### Level 1 — Street Kid · Getting around
- Where am I / what's here: `pwd`, `ls`, `ls -la`, `ls -lh`, `ls -t`
- Moving: `cd`, `cd ~`, `cd -`, `cd ..`, absolute vs relative paths, `.` and `..`
- Making & moving: `mkdir`, `mkdir -p`, `touch`, `cp`, `cp -r`, `mv` (move + rename), `rm`, `rm -r`, `rm -i`, `rmdir`
- Reading files: `cat`, `less`, `head`, `tail`, `head -n`, `tail -n`
- Getting help: `man`, `--help`, `whatis`, `type`
- Keyboard: Tab completion, `↑`, `Ctrl+C`, `Ctrl+L`, `clear`

### Level 2 — Punk · Search, pipes & redirection
- Pipes: `|`, chaining commands
- Redirection: `>`, `>>`, `<`, `2>`, `2>&1`, `&>`, `/dev/null`
- Searching text: `grep`, `grep -i`, `-r`, `-n`, `-v`, `-c`, `-l`, `-E`
- Finding files: `find . -name`, `-iname`, `-type f/d`, `-mtime`, `-size`
- Text tools: `wc -l`, `sort`, `sort -n`, `sort -r`, `uniq`, `uniq -c`, `cut -d -f`, `tr`, `tee`
- Shell history: `history`, `!!`, `!$`, `Ctrl+R`
- Locating: `which`, `whereis`, `locate`

### Level 3 — Merc · Permissions, processes & the system
- Permissions: `rwx`, reading `ls -l`, `chmod 755`, `chmod +x`, `chmod u+w`, `chown`, `sudo`
- Processes: `ps aux`, `ps aux | grep`, `top`, `htop`, `kill`, `kill -9`, `pkill`, `pgrep`
- Jobs: `&`, `jobs`, `fg`, `bg`, `Ctrl+Z`, `nohup`
- Disk & memory: `df -h`, `du -sh`, `du -sh * | sort -h`, `free -h`
- Environment: `env`, `echo $PATH`, `export`, `alias`, `~/.bashrc`, `source`
- Archives: `tar -czf`, `tar -xzf`, `tar -tf`, `zip`, `unzip`, `gzip`
- Users & system: `whoami`, `id`, `uname -a`, `uptime`, `hostname`

### Level 4 — Netrunner · Loops & scripting basics
- Script setup: shebang `#!/usr/bin/env bash`, `chmod +x`, `./script.sh`
- Variables: assignment (no spaces!), `$var`, `"$var"`, `${var}`
- Quoting: `"double"` vs `'single'` vs no quotes, and why it matters
- Command substitution: `$(command)`
- Exit codes: `$?`, `&&`, `||`, `true`, `false`
- Conditionals: `if`, `[ ]` vs `[[ ]]`, `-f`, `-d`, `-z`, `-n`, `-eq`, `==`
- **for loops**: over a list, over files (`for f in *.txt`), over ranges (`{1..10}`, `seq`), C-style `for ((i=0; i<5; i++))`
- **while loops**: counters, `while read -r line; do …; done < file`, infinite loop with `break`
- `case` statements
- Arguments: `$1`, `$2`, `$@`, `$#`, `$0`
- Functions: defining, calling, `local`, `return`

### Level 5 — Fixer · Power tools
- `xargs`, `xargs -I {}`, `find … -print0 | xargs -0`
- `find … -exec cmd {} \;` vs `-exec cmd {} +`
- `awk`: `'{print $1}'`, `-F`, `NR`, `NF`, sums, conditions
- `sed`: `s/old/new/`, `s///g`, `-i`, deleting lines, ranges
- Brace expansion: `mkdir -p proj/{src,docs,tests}`, `cp file{,.bak}`
- Here-docs `<<EOF` and here-strings `<<<`
- Process substitution: `diff <(cmd1) <(cmd2)`
- Safety: `set -euo pipefail`, `trap … EXIT`
- Remote & network: `ssh`, `scp`, `rsync -avz`, `curl -s`, `curl -O`, `wget`, `ping`, `ss -tulpn`
- Services & logs: `systemctl status/start/enable`, `journalctl -u`, `journalctl -f`, `tail -f`
- Scheduling: `crontab -e`, cron syntax

### Level 6 — Legend · Niche daily drivers & mastery
- Parameter expansion: `${var:-default}`, `${var%.*}`, `${var##*/}`, `${var/old/new}`, `${#var}`
- Arrays: declare, loop `"${arr[@]}"`, `mapfile -t`
- `getopts` for script flags
- Comparing: `diff -u`, `comm`, `cmp`, `column -t`
- Watching & limiting: `watch -n`, `timeout`, `time`
- Debugging: `bash -x`, `set -x`, `strace`, `lsof`, `lsof -i :PORT`
- JSON: `jq '.key'`, `jq -r`, filters
- Multiplexing: `tmux` sessions, split, detach/attach
- One-liner challenges combining 3+ tools
- Real scenario chains: log analysis, bulk rename, cleanup scripts

---

## Kernel Track

Build systems, binaries and kernel tooling. Main track Level 4 (loops & scripting) helps from K3 on, but it isn't required.

### K1 — Ripper · Makefile foundations & gcc
- Anatomy: target, prerequisites, recipe. Recipes must start with a **tab**
- Default goal (first target), `make <target>`, `.PHONY`, `all`, `clean`
- Variables: `CC`, `CFLAGS`, `LDFLAGS`, `LDLIBS`
- Assignment: `=` (recursive) vs `:=` (immediate) vs `?=` (if unset) vs `+=` (append)
- Automatic variables: `$@`, `$<`, `$^`, `$?`, `$*`
- Pattern rules: `%.o: %.c`, built-in implicit rules and why `make -r` disables them
- Running make: `-n` (dry run), `-j$(nproc)`, `-B` (force), `-C dir`, `-f file`, `VAR=value` on the command line
- Silencing: `@` prefix, `-` prefix (ignore errors)
- gcc basics: `-c`, `-o`, `-Wall -Wextra -Werror`, `-g`, `-O0` / `-O2`, `-I`, `-D`, `-L`, `-l`
- gcc stages: `-E` (preprocess), `-S` (assembly), `-c` (object), then link
- **Build it:** write a Makefile for a small multi-file C project from scratch

### K2 — Chrome · Real Makefiles, binaries & kernel builds
- Functions: `$(wildcard)`, `$(patsubst)`, `$(SRCS:.c=.o)`, `$(addprefix)`, `$(notdir)`, `$(shell)`, `$(foreach)`
- Auto dependencies: `-MMD -MP` and `-include $(DEPS)`
- Out-of-tree build dirs: `$(BUILD)/%.o: src/%.c`, `mkdir -p $(@D)`
- Order-only prerequisites: `target: deps | $(BUILD)`
- Conditionals: `ifeq`, `ifdef`, `DEBUG=1` builds
- Debugging make: `$(info)`, `$(warning)`, `$(error)`, `make -p`, `make --trace`
- Freestanding kernel flags: `-ffreestanding`, `-nostdlib`, `-fno-builtin`, `-fno-stack-protector`, `-mno-red-zone`, `-fno-pic`, `-mcmodel=kernel`
- Linking: `ld -T linker.ld`, `-nostdlib`, `-Map=kernel.map`, what `ENTRY` and `SECTIONS` do in a linker script
- Assembling: `nasm -f elf64`, `as`, `.S` vs `.s` (preprocessed or not)
- Inspecting binaries: `objdump -d`, `-h`, `-M intel`, `readelf -h/-S/-s/-l`, `nm`, `size`, `file`, `xxd`, `hexdump -C`, `addr2line -e`, `objcopy -O binary`
- Linux kernel builds: `make defconfig`, `menuconfig`, `olddefconfig`, `make -j$(nproc)`, `V=1`, `O=build/`
- Kbuild modules: `obj-m += mod.o` and `make -C /lib/modules/$(uname -r)/build M=$(PWD) modules`
- **Build it:** a kernel Makefile with asm + C, a build dir, a linker script, and an `iso` or `run` target

### K3 — Black ICE · CMake
- Configure vs build: `cmake -S . -B build`, then `cmake --build build -j`
- Generators: `-G Ninja` vs Unix Makefiles, `cmake --build` works with either
- Cache variables: `-DCMAKE_BUILD_TYPE=Debug/Release/RelWithDebInfo`, `-D` options, `ccmake`, `cmake -L`, deleting `CMakeCache.txt`
- Basics: `cmake_minimum_required`, `project(… LANGUAGES C ASM)`, `add_executable`, `add_library` (STATIC/SHARED/OBJECT)
- Target-based commands: `target_include_directories`, `target_compile_options`, `target_compile_definitions`, `target_link_libraries`, `target_link_options`
- `PUBLIC` vs `PRIVATE` vs `INTERFACE`, and why target commands beat global `include_directories`
- Variables & logic: `set`, `option`, `if()`, `message()`, `file(GLOB …)` (and why people avoid it)
- `CMAKE_EXPORT_COMPILE_COMMANDS=ON` makes `compile_commands.json` for clangd / editor autocomplete
- Cross-compiling: toolchain files, `CMAKE_TOOLCHAIN_FILE`, `CMAKE_SYSTEM_NAME Generic`, `CMAKE_C_COMPILER`, `CMAKE_TRY_COMPILE_TARGET_TYPE STATIC_LIBRARY`
- Kernel builds in CMake: linker script with `target_link_options(-T …)`, `set_target_properties(LINK_DEPENDS)`, custom post-build steps with `add_custom_command(POST_BUILD)`, `add_custom_target(run …)`
- Subprojects: `add_subdirectory`, `FetchContent` basics
- Testing: `enable_testing`, `add_test`, `ctest`
- Make vs CMake: when each is the better fit
- **Build it:** a `CMakeLists.txt` + toolchain file for a freestanding kernel

### K4 — Daemon · Run & debug
- QEMU: `qemu-system-x86_64 -kernel`, `-cdrom`, `-drive`, `-m`, `-smp`, `-nographic`, `-serial stdio`, `-d int,cpu_reset`, `-no-reboot`, `-no-shutdown`, `-monitor stdio`
- QEMU + GDB: `-s -S`, `gdb` → `target remote :1234`, `symbol-file`, `add-symbol-file`
- GDB: `break`, `hbreak`, `continue`, `step`/`next`/`stepi`, `info registers`, `x/16x $rsp`, `x/10i $rip`, `bt`, `layout asm`/`layout src`, `display`, `.gdbinit`
- Kernel runtime: `dmesg -w`, `dmesg -T`, `lsmod`, `insmod`, `rmmod`, `modprobe`, `modinfo`
- `/proc` and `/sys`: `/proc/cpuinfo`, `/proc/interrupts`, `/proc/meminfo`, `/proc/kallsyms`, `/sys/module`
- Disk images: `dd if= of= bs= count= conv=notrunc`, `mkfs`, `losetup`, `mount -o loop`, `grub-mkrescue`
- Tracing: `strace -f`, `ltrace`, `ldd`

### K5 — Soulkiller · Source tree, git & performance
- Navigating huge trees: `grep -rn --include='*.c'`, `rg` (ripgrep) with `-t c` and `-w`, `ctags -R`, `cscope -Rb`, `git grep`
- Git archaeology: `git log -S`, `git log -p -- file`, `git blame -L`, `git bisect start/good/bad/run`, `git show`
- Kernel-style patches: `git format-patch`, `git am`, `scripts/checkpatch.pl`, `scripts/get_maintainer.pl`
- Performance: `perf stat`, `perf record`/`perf report`, `perf top`, `time`, `valgrind` basics
- Static analysis: `make C=1` (sparse), `-fsanitize=address,undefined` for userspace test code
- Scenario chains: "kernel triple-faults on boot, find out why", "find which commit broke the build"

---

## Session Log

Newest first. Full details live in [[Linux Results]].

| Date | Track | Level | Score | Change | Note |
|---|---|---|---|---|---|
| 2026-12-30 | Main | 5 — Fixer | 7 / 9 (78%) | none | [[2026-12-30 Linux Quiz]] |
| 2026-12-29 | Main | 5 — Fixer | 6.5 / 9 (72%) | none | [[2026-12-29 Linux Quiz]] |
| 2026-12-28 | Main | 5 — Fixer | 5 / 9 (56%) | none | [[2026-12-28 Linux Quiz]] |
| 2026-12-27 | Main | 5 — Fixer | 5 / 9 (56%) | none | [[2026-12-27 Linux Quiz]] |
| 2026-12-26 | Main | 4 — Netrunner | 8 / 9 (89%) | ⬆️ up to 5 — Fixer (streak 2/2) | [[2026-12-26 Linux Quiz]] |
| 2026-12-24 | Main | 4 — Netrunner | 7.5 / 9 (83%) | none (streak 1/2) | [[2026-12-24 Linux Quiz]] |
| 2026-12-22 | Main | 4 — Netrunner | 7 / 9 (78%) | none | [[2026-12-22 Linux Quiz]] |
| 2026-12-21 | Main | 4 — Netrunner | 5 / 9 (56%) | none | [[2026-12-21 Linux Quiz]] |
| 2026-12-20 | Main | 4 — Netrunner | 5.5 / 9 (61%) | none | [[2026-12-20 Linux Quiz]] |
| 2026-12-18 | Main | 4 — Netrunner | 5.5 / 9 (61%) | none | [[2026-12-18 Linux Quiz]] |
| 2026-12-17 | Main | 4 — Netrunner | 6.5 / 9 (72%) | none | [[2026-12-17 Linux Quiz]] |
| 2026-12-13 | Main | 4 — Netrunner | 7 / 9 (78%) | none | [[2026-12-13 Linux Quiz]] |
| 2026-12-12 | Main | 4 — Netrunner | 5.5 / 9 (61%) | none | [[2026-12-12 Linux Quiz]] |
| 2026-12-10 | Main | 4 — Netrunner | 6.5 / 9 (72%) | none | [[2026-12-10 Linux Quiz]] |
| 2026-12-09 | Main | 4 — Netrunner | 6.5 / 9 (72%) | none | [[2026-12-09 Linux Quiz]] |
| 2026-12-08 | Main | 4 — Netrunner | 6 / 9 (67%) | none (<50% streak reset) | [[2026-12-08 Linux Quiz]] |
| 2026-12-07 | Main | 4 — Netrunner | 3.5 / 9 (39%) | none (<50% streak 1/2) | [[2026-12-07 Linux Quiz]] |
| 2026-12-06 | Main | 4 — Netrunner | 6 / 9 (67%) | none | [[2026-12-06 Linux Quiz]] |
| 2026-12-05 | Main | 3 — Merc | 7.5 / 9 (83%) | ⬆️ up to 4 — Netrunner (streak 2/2) | [[2026-12-05 Linux Quiz]] |
| 2026-12-03 | Main | 3 — Merc | 7.5 / 9 (83%) | none (streak 1/2) | [[2026-12-03 Linux Quiz]] |
| 2026-12-02 | Main | 3 — Merc | 6.5 / 9 (72%) | none (streak reset) | [[2026-12-02 Linux Quiz]] |
| 2026-12-01 | Main | 3 — Merc | 8 / 9 (89%) | none (streak 1/2) | [[2026-12-01 Linux Quiz 2]] |
| 2026-12-01 | Main | 3 — Merc | 5.5 / 9 (61%) | none (streak reset) | [[2026-12-01 Linux Quiz]] |
| 2026-11-30 | Main | 3 — Merc | 7.5 / 9 (83%) | none (streak 1/2) | [[2026-11-30 Linux Quiz]] |
| 2026-11-28 | Main | 3 — Merc | 6 / 9 (67%) | none | [[2026-11-28 Linux Quiz]] |
| 2026-11-27 | Main | 3 — Merc | 6.5 / 9 (72%) | none | [[2026-11-27 Linux Quiz]] |
| 2026-11-26 | Main | 2 — Punk | 7.5 / 9 (83%) | ⬆️ up to 3 — Merc (streak 2/2) | [[2026-11-26 Linux Quiz]] |
| 2026-11-25 | Main | 2 — Punk | 7.5 / 9 (83%) | none (streak 1/2) | [[2026-11-25 Linux Quiz]] |
| 2026-11-24 | Main | 2 — Punk | 3 / 5 (60%) | none | [[2026-11-24 Linux Quiz 2]] (redirection drill) |
| 2026-11-24 | Main | 2 — Punk | 6.5 / 9 (72%) | none | [[2026-11-24 Linux Quiz]] |
| 2026-11-23 | Main | 2 — Punk | 4.5 / 9 (50%) | none | [[2026-11-23 Linux Quiz]] |
| 2026-11-21 | Main | 2 — Punk | 3.5 / 9 (39%) | none | [[2026-11-21 Linux Quiz]] |
| 2026-11-20 | Main | 2 — Punk | 5 / 9 (56%) | none | [[2026-11-20 Linux Quiz]] |
| 2026-11-19 | Main | 2 — Punk | 5 / 9 (56%) | none | [[2026-11-19 Linux Quiz]] |
| 2026-11-18 | Main | 1 — Street Kid | 7.5 / 9 (83%) | ⬆️ early up to 2 (3/3 previews) | [[2026-11-18 Linux Quiz 3]] |
| 2026-11-18 | Main | 1 — Street Kid | 7 / 9 (78%) | none | [[2026-11-18 Linux Quiz 2]] |
| 2026-11-18 | Main | 1 — Street Kid | 5 / 9 (56%) | none | [[2026-11-18 Linux Quiz]] |
| 2026-11-17 | Main | 1 — Street Kid | 6 / 9 (67%) | none | [[2026-11-17 Linux Quiz]] |
