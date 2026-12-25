---
title: Linux Debrief
source: "[[Mikoshi/Ripperdoc/Linux/Linux|Linux]]"
tags: [ripperdoc, linux, jacked-in]
created: 2026-11-21
status: active
---

## Description

Read this before you jack in. It mirrors the [[Mikoshi/Ripperdoc/Linux/Quiz#Review Queue|Review Queue]]: start with Focus, then answer each self-check in your head before you peek.

Built from: [[2026-12-24 Linux Quiz]]

## Focus

1. `$#` / `[[ -d $1 ]]` guard + `exit 1` 🟡 🟡 🟡 🟡 ✅ ❌ 🟡 🟡 🟡
2. `find … -exec cmd {} \;` 🟡 ❌ ❌ ❌ ❌ ✅
3. `"$@"` / `$#` ❌ ✅ ❌ 🟡 ✅ 🟡 ✅ (one ✅ from clearing)

## Notes

### Main track

#### `$#` / `[[ -d $1 ]]`: guard the script's input, then `exit 1`
🟡 🟡 🟡 🟡 ✅ ❌ 🟡 🟡 🟡 · last slip: no closing `"` after `<image>`, again; no shebang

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

#### `find … -exec cmd {} \;`: run a command on each file found
🟡 ❌ ❌ ❌ ❌ ✅ · last slip: `-exec rm` with no `{} \;`; didn't say what `+` does · ⚡ preview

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
❌ ✅ ❌ 🟡 ✅ 🟡 ✅ · last slip: printed the quotes: `"512 M"` instead of `512 M`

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
❌ ✅ ✅ ✅ ❌ 🟡 ✅ 🟡 · last slip: no `exit 1` in the `*)` branch

```bash
case "$1" in
  build|b) echo "building" ;;
  *)       echo "unknown: $1"; exit 1 ;;
esac
```
- `pattern)` then commands then `;;`. `|` = or. `*)` catch-all goes last.
- Close with `esac`, not `done` or `fi`. Print the value with `$1`.
- A bad argument is a failure: put `exit 1` in `*)`, before `;;`.

> [!info]- New to this?
> `case` compares one value against a list of glob patterns, top to bottom, and runs the first branch that matches. It's a tidier `if … elif … elif`. Patterns are globs, so `*.asm)` or `[Mm]akefile)` work. Every branch ends with `;;`, and the whole block ends with `esac` (case backwards), like `if`/`fi`.

> [!question]- Self-check: print `asm` for `.asm` or `.S` files in `$f`, `other` for anything else.
> `case "$f" in *.asm|*.S) echo asm ;; *) echo other ;; esac`

#### `while true; do …; break; done`: loop until something happens
❌ 🟡 🟡 ✅ · last slip: left out `do` after `while true;` and `; then` after `]`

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

#### `greet() { …; }`: write a function that reports success or failure
❌ ✅ 🟡 🟡 · last slip: `cmmand` typo, so the check always failed; printed `ok` without the name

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

#### `for ((i=0; i<5; i++))`: count with a C-style loop
❌ ✅ · last slip: wrote Python's `range(0..4)`

```bash
for ((i=0; i<5; i++)); do
  echo "$i"      # 0 1 2 3 4, one per line
done
```
- Double parentheses, with `;` between start, condition and step.
- Variables work inside: `i<n`. No `$` needed there.

> [!question]- Self-check: print 10, 8, 6, 4, 2 with a C-style loop.
> `for ((i=10; i>0; i-=2)); do echo "$i"; done`

#### `sed -i 's/old/new/g' file`: find and replace inside a file
❌ · last slip: wrote `sed config.txt true false` · ⚡ preview

```bash
sed 's/false/true/g' config.txt      # print the result, file unchanged
sed -i 's/false/true/g' config.txt   # change the file itself
```
- Script in single quotes first, file last.
- `s` = substitute, `g` = every match on the line, `-i` = edit in place.

> [!question]- Self-check: change every `x86` to `arm` in `build.conf`, saving the file.
> `sed -i 's/x86/arm/g' build.conf`

#### `awk '{print $2}'`: print one column
🟡 · last slip: no single quotes around the program · ⚡ preview

```bash
ps aux | awk '{print $2}'            # column 2: the PIDs
awk -F: '{print $1}' /etc/passwd     # split on : instead of spaces
```
- Single quotes around the program, so the shell leaves `$2` alone.
- Here `$2` is awk's column 2, not a script argument. `$0` is the whole line.

> [!question]- Self-check: print the file sizes (column 5) from `ls -l`.
> `ls -l | awk '{print $5}'`

#### `"$i"` / `"${i}"`: read the loop variable
🟡 · last slip: `"Pass {$1}"`: wrong variable, and braces outside the `$`

```bash
for i in {1..3}; do echo "Pass $i"; done   # Pass 1, Pass 2, Pass 3
echo "${i}th"                              # braces go after the $
```
- Use the name you gave after `for`. `$1` is the script's first argument.
- Braces go after the `$`: `${i}`, not `{$i}`.

> [!question]- Self-check: with `i=4`, what does `echo "{$i} ${i}x"` print?
> `{4} 4x`

### Kernel track

No sessions yet.

## Parked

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

- `for f in *.c; do …; done`: bare glob, `"$f"` is already the full path, close every quote · cleared 2026-12-24
- `a && b || c`: each operator checks whatever ran last; a skipped command keeps the status · cleared 2026-12-24
- `${var}`: `_` is part of a name, `.` and `-` end it · cleared 2026-12-24
- `"$var"`: quoted stays one argument, bare splits on spaces · cleared 2026-12-24
- `((counter++))`: math only happens in `(( ))`; `-le`/`-lt` for numbers in `[ ]` · cleared 2026-12-21
- `$?`: exit code of the last command, always a number; 0 = success · cleared 2026-12-21
- `$(cmd)`: runs a command and drops its output in place; `wc -l < file` for a bare count · cleared 2026-12-20
- `return 0` = success: 0 is true, `return` prints nothing, `exit` ends the script · cleared 2026-12-17
- `while read -r line; do …; done < file`: loop over lines · cleared 2026-12-17
- `case … esac`: `;;` ends a branch, `*)` catch-all, `esac` closes · cleared 2026-12-12

## Links

- ⬆ [[Mikoshi/Ripperdoc/Linux/Linux|Linux]]
- [[Mikoshi/Ripperdoc/Linux/Quiz|Quiz]]: the live Review Queue
