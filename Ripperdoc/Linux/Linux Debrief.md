---
title: Linux Debrief
source: "[[Mikoshi/Ripperdoc/Linux/Linux|Linux]]"
tags: [ripperdoc, linux, jacked-in]
created: 2026-11-21
status: active
---

## Description

Read this before you jack in. It mirrors the [[Mikoshi/Ripperdoc/Linux/Quiz#Review Queue|Review Queue]]: start with Focus, then answer each self-check in your head before you peek.

Built from: [[2026-12-18 Linux Quiz]]

## Focus

1. `for f in *.c` loop over files ❌ 🟡 🟡 🟡 ❌ 🟡 🟡 ✅ 🟡
2. `$(cmd)` command substitution ❌ 🟡 ✅ 🟡 🟡 ❌ ✅ 🟡 ✅ (one ✅ from clearing)
3. `((counter++))` 🟡 🟡 🟡 ✅ (one ✅ from clearing)

## Notes

### Main track

#### `for f in *.c; do …; done`: loop over files
❌ 🟡 🟡 🟡 ❌ 🟡 🟡 ✅ 🟡 · last slip: stray `'` in `*.c'`, so the quote never closed

```bash
for f in *.c; do
    echo "compiling: $f"
done
```
- The glob stays bare: `*.c`, not `'*.c'` or `*.c'`. Quoting it makes it literal text.
- Close every quote. An open `'` or `"` makes bash wait at `>`.
- Quote the variable when you use it: `"$f"`.

> [!question]- Self-check: make every `.sh` file in this folder executable and print its name.
> `for f in *.sh; do chmod +x "$f"; echo "$f"; done`

#### `$(cmd)`: use a command's output as a value
❌ 🟡 ✅ 🟡 🟡 ❌ ✅ 🟡 ✅ · last slip: `$(wc -l < src/)` to count files (that's a directory, not a list)

```bash
today=$(date +%F)              # 2026-12-06
n=$(wc -l < /etc/passwd)       # bare number, no file name
echo "users: $n"               # read it back with a $
```
- `$(cmd)` runs `cmd` and drops its output right there. `${var}` is a variable, not a command.
- Lines in a file: `wc -l < file`. Files in a dir: `ls dir/*.c | wc -l`.
- Give it input: `$(wc -l)` with no file waits on the keyboard, so the script hangs.

> [!question]- Self-check: print each `.md` file followed by its line count.
> `for f in *.md; do echo "$f $(wc -l < "$f")"; done`

#### `$#` / `[[ -d $1 ]]`: guard the script's input, then `exit 1`
🟡 🟡 🟡 🟡 ✅ ❌ · last slip: skipped (`-ne 1` count check + `! -b` device check)

```bash
if [ $# -ne 1 ]; then
    echo "usage: ./flash.sh <device>"; exit 1
fi
[[ -b $1 ]] || { echo "not a block device: $1"; exit 1; }
```
- `exit 1` ends the script. `return` only works inside a function.
- `[` is a command: spaces inside both brackets, `[ "$#" -eq 0 ]`.
- `!` flips a test: `[[ ! -d $1 ]]` = "not a directory".

> [!info]- New to this?
> A guard is an `if` at the top of a script that checks its input and quits early if the input is bad. The check is a test in `[ ]` or `[[ ]]`. `$#` is the argument count, `-eq`/`-ne` compare numbers, and `-f`/`-d`/`-b` ask "is this a file / directory / block device?". In the failure branch, print what went wrong, then `exit 1` so the caller knows the script failed. Shape: `if <bad>; then echo "…"; exit 1; fi`.

> [!question]- Self-check: exit with `usage: ./run.sh <file>` unless exactly one argument was passed.
> `if [ $# -ne 1 ]; then echo "usage: ./run.sh <file>"; exit 1; fi`

#### `a && b || c`: run on success / run on failure
❌ ✅ 🟡 🟡 ✅ 🟡 · last slip: said `false || false && echo E || echo F` prints `E`

```bash
false && echo "A" || echo "B"            # B
false || false && echo "E" || echo "F"   # F
make && ./run                            # run only if the build worked
```
- Each `&&` / `||` checks the status of whatever ran **last**. `&&` on success, `||` on failure.
- A skipped command keeps the last status: `true || x && y` skips `x` and runs `y`.
- What prints is the text, never the exit code.

> [!question]- Self-check: what does `true || echo A && echo B` print?
> `B` (`echo A` is skipped, status stays 0, so `&& echo B` runs)

#### `find … -exec cmd {} \;`: run a command on each file found
🟡 ❌ ❌ ❌ · last slip: `find build/ *.o -exec rm;`; no `-name`, no `{} \;`; said `rm -r` to batch · ⚡ preview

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
❌ ✅ ❌ 🟡 · last slip: said a `"$@"` loop over `"release v2" kernel "x86 64"` prints 4 lines (it's 3)

```bash
for arg in "$@"; do
    echo "option: $arg"
done
# ./tag.sh "release v2" kernel → option: release v2, option: kernel
```
- Keep the quotes: `"$@"` keeps `"my file"` as one argument. Bare `$@` splits it.
- `$#` = how many (a quoted phrase counts once). `"$*"` joins them all into one string.

> [!info]- New to this?
> When you run `./build.sh fast debug clean`, the words after the script name are its **arguments**. `"$@"` expands to all of them. It's the same `for x in LIST` loop you use with `*.txt`; only the list changes.

> [!question]- Self-check: `./a.sh "one two" three`: what's `$#` and what's `$1`?
> `2`, and `one two`

#### `((counter++))`: math in bash
🟡 🟡 🟡 ✅ · last slip: fixed `<` with `-le` (should be `-lt`) and left a bare `n++` again

```bash
counter=1
while [ "$counter" -le 5 ]; do
    echo "$counter"; ((counter++))
done
```
- Bare `counter++` → `command not found`, and the value never changes. Math only happens in `(( ))`.
- `$(( ))` does the math and returns it: `total=$((a + b))`.
- In `[ ]`, compare numbers with `-eq -le -lt …`. There, `<` is a redirect.

> [!question]- Self-check: add 1 to `n` and print it, in one line.
> `((n++)); echo "$n"` (or `n=$((n + 1)); echo "$n"`)

#### `$?`: exit code of the last command
🟡 ✅ 🟡 ✅ · last slip: wrote `code: user`; `$?` is never text

```bash
ls /nope; echo $?              # 2
is_root || echo user; echo $?  # user, then 0 (echo succeeded)
make; rc=$?                    # save it right away
```
- Always a number, from the **last** command only. 0 = success.
- Any command after resets it, so save it in a variable first.

> [!question]- Self-check: `false; echo "a"; echo $?` prints what?
> `a`, then `0` (the `echo` succeeded)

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
❌ · last slip: said `ls -d $dir` with `dir="my kernel"` lists `my kernel`

```bash
dir="my kernel"
ls -d $dir     # ls gets 2 args: my, kernel → both "No such file"
ls -d "$dir"   # ls gets 1 arg: my kernel → works
```
- Unquoted, a variable gets split on spaces into separate arguments. Quoted, it stays whole.
- Default: quote every variable.

> [!info]- New to this?
> Before a command runs, bash expands `$dir` to its value, then splits that value on spaces, unless it's inside `"…"`. So `ls $dir` really runs `ls my kernel`, which is two separate names. Quoting it as `"$dir"` passes `my kernel` as one name. It's the same reason `"$@"` keeps `"release v2"` as one argument.

> [!question]- Self-check: `f="old notes.txt"; rm $f`. What does `rm` try to delete?
> Two files: `old` and `notes.txt`. Use `rm "$f"`.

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

#### `cp file{,.bak}`: back up a file without retyping the name
❌ · last slip: typed the name twice (and `.yaml` for `.yml`) · ⚡ preview

```bash
cp config.yml{,.bak}     # → cp config.yml config.yml.bak
mv config.yml{.bak,}     # → mv config.yml.bak config.yml (restore)
mkdir -p src/{lib,bin}   # → src/lib src/bin
```
- Each item in `{ }` is glued to the text around it. An empty item = the bare name.

> [!info]- New to this?
> Brace expansion turns `pre{a,b}post` into `preapost prebpost` before the command runs. With `{,.bak}`, the first item is empty, so you get `config.yml` and `config.yml.bak`, which are exactly the two arguments `cp` needs. Check any expansion first with `echo`: `echo cp config.yml{,.bak}`.

> [!question]- Self-check: rename `notes.txt` to `notes.md` with braces.
> `mv notes.{txt,md}`

#### `sed -i 's/old/new/g' file`: find and replace in a file
❌ · last slip: wrote `sed config.txt true false` · ⚡ preview

```bash
sed 's/false/true/' f          # first match per line, prints to screen
sed 's/false/true/g' f         # every match
sed -i 's/false/true/g' f      # edit the file itself
sed -i.bak 's/a/b/g' f         # keep f.bak first
```
- Script first, in single quotes: `s/old/new/`. The file goes last.
- Without `-i`, `sed` only prints. The file is unchanged.

> [!info]- New to this?
> `sed` is a stream editor: it reads a file line by line, applies a small script, and prints the result. `s/old/new/` means "substitute". The trailing `g` (global) replaces every match on a line instead of just the first. `-i` writes the result back into the file.

> [!question]- Self-check: change every `debug=false` to `debug=true` in `app.conf`, keeping a backup.
> `sed -i.bak 's/debug=false/debug=true/g' app.conf`

#### `for ((i=0; i<5; i++))`: C-style counting loop
❌ ✅ · last slip: wrote `for i in range(0..4)`

```bash
for ((i=0; i<5; i++)); do echo "$i"; done    # C-style
for i in {0..4}; do echo "$i"; done          # brace range (no variables inside)
for i in $(seq 0 "$n"); do echo "$i"; done   # works with variables
```
- Bash has no `range()`. C-style needs **double** parentheses.

> [!question]- Self-check: count from 10 down to 1.
> `for ((i=10; i>=1; i--)); do echo "$i"; done` (or `for i in {10..1}`)

### Kernel track

No sessions yet.

## Parked

- `greet() { …; }`: `()` stays empty, args are `$1`…; call it with no parentheses · parked 2026-12-18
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

- `return 0` = success: 0 is true, `return` prints nothing, `exit` ends the script · cleared 2026-12-17
- `while read -r line; do …; done < file`: loop over lines · cleared 2026-12-17
- `case … esac`: `;;` ends a branch, `*)` catch-all, `esac` closes · cleared 2026-12-12
- `if [ -f file ]; then …; else …; fi`: spaces inside `[ ]`, `fi` closes · cleared 2026-12-12
- `kill` / `kill -9`: SIGTERM 15 vs SIGKILL 9 · cleared 2026-12-09
- `du -sh * | sort -h | tail` · cleared 2026-12-09
- `tar -xzf … -C dir` · cleared 2026-12-06
- `pgrep` · cleared 2026-12-02
- `Ctrl+Z` → `jobs` → `fg` · cleared 2026-12-01

## Links

- ⬆ [[Mikoshi/Ripperdoc/Linux/Linux|Linux]]
- [[Mikoshi/Ripperdoc/Linux/Quiz|Quiz]]: the live Review Queue
