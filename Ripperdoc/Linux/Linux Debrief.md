---
title: Linux Debrief
source: "[[Mikoshi/Ripperdoc/Linux/Linux|Linux]]"
tags: [ripperdoc, linux, jacked-in]
created: 2026-11-21
status: active
---

## Description

Read this before you jack in. It mirrors the [[Mikoshi/Ripperdoc/Linux/Quiz#Review Queue|Review Queue]]: start with Focus, then answer each self-check in your head before you peek.

Built from: [[2026-12-27 Linux Quiz]]

## Focus

1. `$#` / `[[ -d $1 ]]` guard + `exit 1` 🟡 🟡 🟡 🟡 ✅ ❌ 🟡 🟡 🟡 ✅
2. `find … -exec cmd {} \;` 🟡 ❌ ❌ ❌ ❌ ✅
3. `case … esac` ❌ ✅ ✅ ✅ ❌ 🟡 ✅ 🟡 ✅ (one ✅ from clearing)

## Notes

### Main track

#### `$#` / `[[ -d $1 ]]`: guard the script's input, then `exit 1`
🟡 🟡 🟡 🟡 ✅ ❌ 🟡 🟡 🟡 ✅ · last slip: left out the shebang; the guard itself was clean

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
🟡 ❌ ❌ ❌ ❌ ✅ · last slip: `-exec rm` with no `{} \;`; didn't say what `+` does

```bash
find . -name "*.tmp" -exec rm {} \;   # one rm per file
find . -name "*.tmp" -exec rm {} +    # one rm for many files, faster
find . -name "*.tmp" -delete          # built-in for this exact job
```
- The pattern needs `-name` in front. A bare `*.o` gets expanded by the shell first.
- `{}` = each path found. `\;` ends it (one run per file); `+` batches them into one run.

> [!question]- Self-check: `chmod 644` every `.c` file under `src/`.
> `find src -name "*.c" -exec chmod 644 {} +`

#### `case … esac`: match one value against patterns
❌ ✅ ✅ ✅ ❌ 🟡 ✅ 🟡 ✅ · last slip: no `exit 1` in the `*)` branch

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

#### `sed -i 's/old/new/g' file`: find and replace inside a file
❌ ❌ ❌ · last slip: no closing `/`, no `g`, no `-i`

```bash
sed 's/false/true/g' config.txt      # print the result, file unchanged
sed -i 's/false/true/g' config.txt   # change the file itself
```
- Script in single quotes first, file last.
- `s` always needs three slashes: `s/old/new/`.
- `g` = every match on the line, `-i` = edit in place.

> [!info]- New to this?
> `sed` reads a file line by line, applies a small script to each line and prints the result. The script `s/old/new/` means "substitute old with new". Without `g`, only the first match on each line changes. Without `-i`, the result goes to the screen and the file stays the same, so run it once without `-i` to check, then add it.

> [!question]- Self-check: change every `x86` to `arm` in `build.conf`, saving the file.
> `sed -i 's/x86/arm/g' build.conf`

#### `greet() { …; }`: write a function that reports success or failure
❌ ✅ 🟡 🟡 ✅ ✅ · last slip: `cmmand` typo, so the check always failed; printed `ok` without the name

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

#### `awk 'cond {action}'`: pick columns and lines, add things up
🟡 ❌ · last slip: gave one line per command; it runs on every line

```bash
ps aux | awk '{print $2}'                 # column 2 of every line
ps aux | awk '$1 == "jt" {print $2}'      # only lines where column 1 is jt
ls -l | awk '{sum += $5} END {print sum}' # add up column 5, print once
awk -F: '{print $1}' /etc/passwd          # split on : instead of spaces
```
- No condition = the action runs on every line. A condition picks the lines.
- `END {…}` runs once, after the last line. That's where totals go.
- Single quotes around the program, so the shell leaves `$2` alone.

> [!info]- New to this?
> `awk` reads its input one line at a time and splits each line into columns: `$1`, `$2` and so on, with `$0` as the whole line. For each line it checks the condition and, if it's true, runs the action in `{ }`. Variables like `sum` start at 0 and keep their value between lines, so `sum += $5` builds a running total.

> [!question]- Self-check: a file has the lines `a 5`, `b 2`, `a 1`. What does `awk '$1 == "a" {n += $2} END {print n}'` print?
> `6` (5 + 1, printed once)

#### `cat > file <<EOF`: write several lines into a file
❌ 🟡 · last slip: wrote `set name=…` as text; hardcoded `0.3` instead of `$ver`

```bash
cat > host.info <<EOF
arch=x86_64
built_by=$USER
EOF
```
- Lines are copied as plain text (no `set`), but `$vars` expand.
- The closing `EOF` sits alone, unindented.
- `<<'EOF'` (quoted) keeps `$vars` literal. `<<<"text"` is the one-line here-string.

> [!info]- New to this?
> A here-doc is a block of text typed right in the script and fed to a command as if it came from a file. `cat` just copies stdin to stdout, and `> host.info` sends that to the file, so together they write the block out. `EOF` is only a marker word. Any word works as long as the opening and closing match.

> [!question]- Self-check: append two lines to `notes.txt` with a here-doc.
> `cat >> notes.txt <<EOF` … lines … `EOF`

#### `cp file{,.bak}`: back up a file in one short command
❌ ❌ ✅ · last slip: skipped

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

#### `find … -print0 | xargs -0`: pass file names safely
🟡 · last slip: typed `'*.0'` (zero) instead of `'*.o'`

```bash
find . -name '*.log' -print0 | xargs -0 echo rm   # preview
find . -name '*.log' -print0 | xargs -0 rm        # do it
```
- Plain `xargs` splits on spaces and newlines, so `my file.log` becomes two names.
- `-print0` ends each name with a NUL byte, and `-0` splits only on that. Use them as a pair.

> [!question]- Self-check: count the lines of every `.c` file under `src/`, even when names have spaces.
> `find src/ -name '*.c' -print0 | xargs -0 wc -l`

#### `diff <(cmd1) <(cmd2)`: compare two commands' output
❌ · last slip: hint, then skipped

```bash
diff <(sort a.txt) <(sort b.txt)     # same lines, any order?
diff <(ls src/) <(ls backup/)        # which names differ?
```
- `<(cmd)` stands in for a file that holds the command's output.
- No space between `<` and `(`. One `<( )` per command.

> [!info]- New to this?
> Some commands, like `diff`, want file names, not piped text, and a pipe can only feed them one input. Process substitution fixes that: bash runs the command inside `<( )` and replaces the whole thing with a path like `/dev/fd/63`, which reads like a file. In the result, `<` marks lines only in the first input and `>` marks lines only in the second.

> [!question]- Self-check: compare the headers (`readelf -h`) of `old.elf` and `new.elf`.
> `diff <(readelf -h old.elf) <(readelf -h new.elf)`

#### `${f##*/}` / `${f%.*}` / `${var:-default}`: trim or default a variable
❌ · last slip: didn't know it · ⚡ preview

```bash
p="iso/boot/kernel.elf"
echo "${p##*/}"        # kernel.elf        file name only
echo "${p%.*}"         # iso/boot/kernel   extension gone
echo "${jobs:-4}"      # 4                 if jobs is unset or empty
```
- `#` cuts from the front, `%` cuts from the end.
- Doubled (`##`, `%%`) cuts as much as it can. Single cuts as little as it can.

> [!info]- New to this?
> Inside `${ }` you can change a variable's value as you read it, without running another program. After `#` or `%` comes a glob for the part to throw away: `*/` is "anything up to a slash" and `.*` is "a dot and what follows". The variable itself doesn't change.

> [!question]- Self-check: with `f=src/main.c`, what does `echo "${f%.c}.o"` print?
> `src/main.o`

#### `cmd > /dev/null`: hide a command's output
🟡 · last slip: left ping's output on screen inside an `if`

```bash
if ping -c 1 box > /dev/null; then echo "up"; fi
ping -c 1 box 2> /dev/null    # hide errors only
ping -c 1 box &> /dev/null    # hide everything
```
- `if` checks the exit status, so it works the same with the output hidden.
- `>` hides normal output only. Errors still show unless you use `&>`.

> [!question]- Self-check: print `git is here` only if `command -v git` succeeds, with no other output.
> `if command -v git > /dev/null; then echo "git is here"; fi`

#### `src/` vs `/src`: relative and absolute paths
🟡 · last slip: `find /src` instead of `find src/`

```bash
find src/ -name "*.c"     # src/ inside the current folder
find /src -name "*.c"     # /src at the root of the disk
```
- A leading `/` always means "start from the root of the disk".
- Files in your project: no leading slash.

> [!question]- Self-check: you're in `/home/jt/kernel`. What full path does `build/boot.o` point to?
> `/home/jt/kernel/build/boot.o`

### Kernel track

No sessions yet.

## Parked

- `"$i"` / `"${i}"`: use the name after `for`; braces go after the `$` · parked 2026-12-27
- `tar -tf file.tar.gz`: `-t` lists the contents; `-f` = the file name comes next · parked 2026-12-27
- `grep -v '^$'`: skip empty lines (`^` = line start, `$` = line end) · parked 2026-12-27
- `tar -czf out.tar.gz dir/`: archive name right after `f`; no `-r`, tar recurses on its own · parked 2026-12-08
- `'$var'` stays literal, `"$var"` expands; single quotes never expand · parked 2026-12-08
- `bg`: resume a suspended job in the background; `&` only at launch · parked 2026-12-07
- `free -h`: RAM (`df -h` is disk) · parked 2026-12-07
- `chown user:group file`: the file name goes last · parked 2026-12-07
- `uname -a` / `uname -r`: kernel version and architecture · parked 2026-12-07
- `id`: your user ID and groups · parked 2026-12-06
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

- `for ((i=0; i<5; i++))`: start, condition, step; variables need no `$` inside · cleared 2026-12-26
- `seq 0 5 15` / `{0..15..5}`: step in the middle for `seq`; braces can't take variables · cleared 2026-12-26
- `while true; do …; break; done`: `if` tests a command directly; `break` leaves the loop · cleared 2026-12-26
- `"$@"` / `$#`: every argument kept whole, and how many there are · cleared 2026-12-26
- `for f in *.c; do …; done`: bare glob, `"$f"` is already the full path, close every quote · cleared 2026-12-24
- `a && b || c`: each operator checks whatever ran last; a skipped command keeps the status · cleared 2026-12-24
- `${var}`: `_` is part of a name, `.` and `-` end it · cleared 2026-12-24
- `"$var"`: quoted stays one argument, bare splits on spaces · cleared 2026-12-24
- `((counter++))`: math only happens in `(( ))`; `-le`/`-lt` for numbers in `[ ]` · cleared 2026-12-21
- `$?`: exit code of the last command, always a number; 0 = success · cleared 2026-12-21

## Links

- ⬆ [[Mikoshi/Ripperdoc/Linux/Linux|Linux]]
- [[Mikoshi/Ripperdoc/Linux/Quiz|Quiz]]: the live Review Queue
