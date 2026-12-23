---
title: Linux Debrief
source: "[[Mikoshi/Ripperdoc/Linux/Linux|Linux]]"
tags: [ripperdoc, linux, jacked-in]
created: 2026-11-21
status: active
---

## Description

Read this before you jack in. It mirrors the [[Mikoshi/Ripperdoc/Linux/Quiz#Review Queue|Review Queue]]: start with Focus, then answer each self-check in your head before you peek.

Built from: [[2026-12-22 Linux Quiz]]

## Focus

1. `for f in *.c` loop over files ❌ 🟡 🟡 🟡 ❌ 🟡 🟡 ✅ 🟡 🟡 🟡 ✅
2. `$#` / `[[ -d $1 ]]` guard + `exit 1` 🟡 🟡 🟡 🟡 ✅ ❌ 🟡 🟡
3. `a && b || c` ❌ ✅ 🟡 🟡 ✅ 🟡 🟡 ❌ ✅ (one ✅ from clearing)

## Notes

### Main track

#### `for f in *.c; do …; done`: loop over files
❌ 🟡 🟡 🟡 ❌ 🟡 🟡 ✅ 🟡 🟡 🟡 ✅ · last slip: `/arch/x86_64/*.asm`; the leading `/` starts at the filesystem root

```bash
for f in *.c; do
    echo "compiling: $f"
done
```
- The glob stays bare: `*.c`, not `'*.c'` or `*.c'`. Quoting it makes it literal text.
- Close every quote. An open `'` or `"` makes bash wait at `>`.
- `$f` already holds the full path, so quote it: `"$f"`. No leading `/` on a path inside the project.

> [!question]- Self-check: make every `.sh` file in this folder executable and print its name.
> `for f in *.sh; do chmod +x "$f"; echo "$f"; done`

#### `$#` / `[[ -d $1 ]]`: guard the script's input, then `exit 1`
🟡 🟡 🟡 🟡 ✅ ❌ 🟡 🟡 · last slip: no closing `"` after `<dir>`; bare `$1` inside `[ ]`

```bash
if [ $# -ne 1 ]; then
    echo "usage: ./flash.sh <device>"; exit 1
fi
[[ -b $1 ]] || { echo "not a block device: $1"; exit 1; }
```
- `exit 1` ends the script. `return` only works inside a function.
- Close every `"`, and quote `"$1"` inside `[ ]`. Spaces inside both brackets.
- `$# -ne 1` = "not exactly one". `-n "$1"` is true when it's set, so it's backwards.

> [!info]- New to this?
> A guard is an `if` at the top of a script that checks its input and quits early if the input is bad. The check is a test in `[ ]` or `[[ ]]`. `$#` is the argument count, `-eq`/`-ne` compare numbers, and `-f`/`-d`/`-b` ask "is this a file / directory / block device?". In the failure branch, print what went wrong, then `exit 1` so the caller knows the script failed. Shape: `if <bad>; then echo "…"; exit 1; fi`.

> [!question]- Self-check: exit with `usage: ./run.sh <file>` unless exactly one argument was passed.
> `if [ $# -ne 1 ]; then echo "usage: ./run.sh <file>"; exit 1; fi`

#### `a && b || c`: run on success / run on failure
❌ ✅ 🟡 🟡 ✅ 🟡 🟡 ❌ ✅ · last slip: missed `D` after `false || echo C && echo D`; added a `G` that `||` skips

```bash
false && echo "A" || echo "B"            # B
false || false && echo "E" || echo "F"   # F
ls /nope || echo "E" && echo "F"        # E, then F (echo E succeeded)
true || echo "E" && echo "F" || echo "G" # F only (echo F succeeded)
```
- Each `&&` / `||` checks the status of whatever ran **last**. `&&` on success, `||` on failure.
- A skipped command keeps the last status: `true || x && y` skips `x` and runs `y`.
- What prints is the text, never the exit code.

> [!question]- Self-check: what does `true || echo A && echo B` print?
> `B` (`echo A` is skipped, status stays 0, so `&& echo B` runs)

#### `find … -exec cmd {} \;`: run a command on each file found
🟡 ❌ ❌ ❌ ❌ · last slip: `-exec rm` with no `{} \;`; didn't say what `+` does · ⚡ preview

```bash
find . -name "*.tmp" -exec rm {} \;   # one rm per file
find . -name "*.tmp" -exec rm {} +    # one rm for many files, faster
find . -name "*.tmp" -delete          # built-in for this exact job
```
- The pattern needs `-name` in front. A bare `*.o` gets expanded by the shell first.
- `{}` = each path found. `\;` ends it (one run per file); `+` batches them into one run.

> [!question]- Self-check: `chmod 644` every `.c` file under `src/`.
> `find src -name "*.c" -exec chmod 644 {} +`

#### `"$@"` / `$#`: a script's arguments
❌ ✅ ❌ 🟡 ✅ 🟡 · last slip: printed the quotes: `"512 M"` instead of `512 M`

```bash
for arg in "$@"; do
    echo "option: $arg"
done
# ./tag.sh "release v2" kernel → option: release v2, option: kernel
```
- Keep the quotes: `"$@"` keeps `"my file"` as one argument. Bare `$@` splits it.
- The shell strips the quotes before the script starts, so they never print.
- `$#` = how many (a quoted phrase counts once). `"$*"` joins them all into one string.

> [!info]- New to this?
> When you run `./build.sh fast debug clean`, the words after the script name are its **arguments**. `"$@"` expands to all of them. It's the same `for x in LIST` loop you use with `*.txt`; only the list changes.

> [!question]- Self-check: `./a.sh "one two" three`: what's `$#` and what's `$1`?
> `2`, and `one two`

#### `case … esac`: match one value against patterns
❌ ✅ ✅ ✅ ❌ 🟡 ✅ · last slip: unclosed quote, no `esac`, literal `<arg>` for `$1`

```bash
case "$1" in
  build|b) echo "building" ;;
  *)       echo "usage: build|clean" ;;
esac
```
- `pattern)` then commands then `;;`. `|` = or. `*)` catch-all goes last.
- Close with `esac`, not `done` or `fi`. Print the value with `$1`.

> [!info]- New to this?
> `case` compares one value against a list of glob patterns, top to bottom, and runs the first branch that matches. It's a tidier `if … elif … elif`. Patterns are globs, so `*.asm)` or `[Mm]akefile)` work. Every branch ends with `;;`, and the whole block ends with `esac` (case backwards), like `if`/`fi`.

> [!question]- Self-check: print `asm` for `.asm` or `.S` files in `$f`, `other` for anything else.
> `case "$f" in *.asm|*.S) echo asm ;; *) echo other ;; esac`

#### `while true; do …; break; done`: loop until something happens
❌ 🟡 🟡 · last slip: left out `do` after `while true;` and `; then` after `]`

```bash
while true; do
  if grep -q PANIC serial.log; then echo "kernel panic!"; break; fi
  sleep 1
done
```
- `while`/`if` run a command and check its exit code. `true` always succeeds; `1` isn't a command.
- Test a command directly: `if grep -q PAT file`. The file name goes last, or grep reads stdin.
- Say the pairs: `while/do/done`, `if/then/fi`. `break` leaves the loop.

> [!info]- New to this?
> `while CMD; do …; done` runs `CMD`, and if it exits 0 it runs the body, then repeats. `while true` never stops on its own, so you leave with `break` when the thing you're waiting for happens. `if` works the same way: it runs a command and branches on its exit code, so `grep -q` (silent, just sets the code) drops straight in. `until CMD` is the flip: loop while `CMD` fails.

> [!question]- Self-check: wait until `build/kernel.bin` exists, then print `ready`.
> `until [ -f build/kernel.bin ]; do sleep 1; done; echo ready`

#### `${var}`: mark where a variable's name ends
🟡 ❌ ✅ · last slip: said `"$arch_$ver"` and `"$arch-$ver"` print nothing (`64` and `x86-64`)

```bash
arch=x86; ver=64
echo "$arch_$ver"       # 64: $arch_ is unset, then $ver
echo "${arch}_${ver}"   # x86_64
echo "$arch-$ver"       # x86-64: - ends the name
```
- A name is letters, digits and `_`. Anything else (`-`, `.`, `/`) ends it.
- Use braces when text sticks to the name: `"${f}.bak"`, `"${dir}_old"`.

> [!question]- Self-check: `v=2; echo "kernel-v$v.0"` vs `echo "build$v_x"`?
> `kernel-v2.0` (`.` ends the name), then `build` (`v_x` is unset)

#### `cp file{,.bak}`: back up a file in one short command
❌ ❌ · last slip: skipped · ⚡ preview

```bash
cp config.yml{,.bak}   # → cp config.yml config.yml.bak
mv config.yml{.bak,}   # → mv config.yml.bak config.yml (restore)
mkdir -p src/{arch,lib}
```
- Braces expand into one word per item, each glued to the text around it.
- An empty item (`{,.bak}`) gives the bare name. Write the name once.

> [!info]- New to this?
> Before a command runs, bash turns `X{a,b}` into two words, `Xa Xb`. So `cp linker.ld{,.bak}` becomes `cp linker.ld linker.ld.bak`: the first item is empty, so you get the plain name. It works with any command: `mkdir -p iso/{boot,modules,docs}` makes three folders, and `-p` creates `iso` too. No spaces inside the braces.

> [!question]- Self-check: what does `echo boot{,.asm,.o}` print?
> `boot boot.asm boot.o`

#### `greet() { …; }`: write a function that reports success or failure
❌ ✅ 🟡 · last slip: no `return 1`, so a missing file still counted as success; no `{ }`

```bash
has_file() {
  if [ -f "$1" ]; then echo "found: $1"; return 0; fi
  echo "missing: $1"; return 1
}
has_file kernel.elf || echo "build it first"
```
- `()` stays empty and the body goes in `{ }`. Arguments are `$1`, `$2`…
- Status = the last command's. `echo` succeeds, so say `return 1` to report failure.
- `return` leaves the function. `exit` ends the whole script.

> [!question]- Self-check: write `is_dir`, which succeeds only if its argument is a directory. Print nothing.
> `is_dir() { [ -d "$1" ]; }` (the test is the last command, so its status is the function's)

#### `uptime`: how long it's been up, and how busy
❌ 🟡 · last slip: `uptime -a` (there's no `-a`)

```bash
uptime      # up 3 days, 2:15, 2 users, load average: 0.52, 0.48, 0.41
uptime -p   # up 3 days, 2 hours
```
- Just `uptime`, no flags. `-a` belongs to `uname`.
- Load average = processes running or waiting over 1, 5 and 15 minutes. Compare it with `nproc`.

> [!question]- Self-check: the box feels slow. One command to see whether the load has been high for the last 15 minutes.
> `uptime` (the third load number)

#### `hostname`: which machine am I on?
❌ 🟡 · last slip: answered `uname`

```bash
hostname   # box2   which machine
whoami     # jt     which user (can be the same on every box)
uname      # Linux  which kernel
```
- Your prompt usually shows both as `user@host`.

> [!question]- Self-check: three SSH tabs are all logged in as `jt`. How do you tell them apart?
> `hostname`

#### `"$var"` vs `$var`: keep a value in one piece
❌ ✅ · last slip: said `ls -d $dir` with `dir="my kernel"` lists `my kernel`

```bash
dir="my kernel"
ls -d $dir     # ls gets 2 args: my, kernel → both "No such file"
ls -d "$dir"   # ls gets 1 arg: my kernel → works
```
- Unquoted, a variable gets split on spaces into separate arguments. Quoted, it stays whole.
- Default: quote every variable. An empty bare `$x` vanishes, which breaks `[ $x = y ]`.

> [!info]- New to this?
> Before a command runs, bash expands `$dir` to its value, then splits that value on spaces, unless it's inside `"…"`. So `ls $dir` really runs `ls my kernel`, which is two separate names. Quoting it as `"$dir"` passes `my kernel` as one name. It's the same reason `"$@"` keeps `"release v2"` as one argument.

> [!question]- Self-check: `f="old notes.txt"; rm $f`. What does `rm` try to delete?
> Two files: `old` and `notes.txt`. Use `rm "$f"`.

#### `cat > file <<EOF`: write several lines into a file
❌ · last slip: skipped · ⚡ preview

```bash
cat > grub.cfg <<EOF
set timeout=0
menuentry "mikoshi" { multiboot2 /boot/kernel.bin }
EOF
```
- Every line up to `EOF` goes to the command's stdin. The closing `EOF` sits alone, unindented.
- `<<'EOF'` (quoted) keeps `$vars` literal. `<<<"text"` is the one-line here-string.

> [!info]- New to this?
> A here-doc is a block of text typed right in the script and fed to a command as if it came from a file. `cat` just copies stdin to stdout, and `> grub.cfg` sends that to the file, so together they write the block out. `EOF` is only a marker word. Any word works as long as the opening and closing match.

> [!question]- Self-check: append two lines to `notes.txt` with a here-doc.
> `cat >> notes.txt <<EOF` … lines … `EOF`

#### `seq` / `{1..3}`: number ranges
❌ ✅ · last slip: skipped

```bash
for i in {1..3}; do echo "n$i"; done   # n1 n2 n3
seq 0 5 15                             # 0 5 10 15 (one per line)
for i in $(seq 1 "$n"); do …; done     # variables: use seq
```
- `seq FIRST STEP LAST`: the step goes in the **middle**.
- `{a..b}` can't hold variables: `{1..$n}` stays literal. `{0..15..5}` takes a step.

> [!question]- Self-check: what does `seq 10 -2 4` print?
> `10 8 6 4` (one per line; the step can be negative)

### Kernel track

No sessions yet.

## Parked

- `for ((i=0; i<5; i++))`: double parentheses, `;` between the parts; no `range()` in bash · parked 2026-12-22
- `sed -i 's/old/new/g' file`: script in quotes first, file last; `-i` edits in place · parked 2026-12-20
- `"$i"` / `"${i}"`: braces go after the `$`; `$1` is the script's first argument · parked 2026-12-18
- `awk '{print $2}'`: program in single quotes so the shell leaves `$2` alone · parked 2026-12-13
- `tar -czf out.tar.gz dir/`: archive name right after `f`; no `-r`, tar recurses on its own · parked 2026-12-08
- `'$var'` stays literal, `"$var"` expands; single quotes never expand · parked 2026-12-08
- `bg`: resume a suspended job in the background; `&` only at launch · parked 2026-12-07
- `free -h`: RAM (`df -h` is disk) · parked 2026-12-07
- `chown user:group file`: the file name goes last · parked 2026-12-07
- `uname -a` / `uname -r`: kernel version and architecture · parked 2026-12-07
- `id`: your user ID and groups · parked 2026-12-06
- `grep -v '^$'`: `^$` = an empty line · parked 2026-12-05
- `tar -tf file.tar.gz`: list the contents without extracting · parked 2026-12-05
- `cmd --help | grep word` / `man`, then `/word`: find a flag · parked 2026-12-03
- `rm -i`: ask before each delete · parked 2026-12-02
- `export VAR=val`: child processes only see exported variables · parked 2026-12-01
- `sort -o f f`: `> f` empties the file before the command reads it · parked 2026-12-01
- `grep -c`: count matching lines (`-n` = line numbers) · parked 2026-11-30
- `2> file`: stderr only; stdout stays on screen · parked 2026-11-30
- `grep -iE 'a|b'`: `-E` makes `|` mean "or"; one pair of quotes · parked 2026-11-30
- `grep -rn`: `-r` recursive, `-n` line numbers · parked 2026-11-28
- `>>` appends, `>` overwrites · parked 2026-11-27
- `ls -A`: hidden files, without `.` and `..` · parked 2026-11-27
- `whatis`: one-line man page summary · parked 2026-11-21
- `touch` on an existing file: updates the timestamp only · parked 2026-11-21

## Cleared

- `((counter++))`: math only happens in `(( ))`; `-le`/`-lt` for numbers in `[ ]` · cleared 2026-12-21
- `$?`: exit code of the last command, always a number; 0 = success · cleared 2026-12-21
- `$(cmd)`: runs a command and drops its output in place; `wc -l < file` for a bare count · cleared 2026-12-20
- `return 0` = success: 0 is true, `return` prints nothing, `exit` ends the script · cleared 2026-12-17
- `while read -r line; do …; done < file`: loop over lines · cleared 2026-12-17
- `case … esac`: `;;` ends a branch, `*)` catch-all, `esac` closes · cleared 2026-12-12
- `if [ -f file ]; then …; else …; fi`: spaces inside `[ ]`, `fi` closes · cleared 2026-12-12
- `kill` / `kill -9`: SIGTERM 15 vs SIGKILL 9 · cleared 2026-12-09
- `du -sh * | sort -h | tail` · cleared 2026-12-09
- `tar -xzf … -C dir` · cleared 2026-12-06

## Links

- ⬆ [[Mikoshi/Ripperdoc/Linux/Linux|Linux]]
- [[Mikoshi/Ripperdoc/Linux/Quiz|Quiz]]: the live Review Queue
