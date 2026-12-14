---
title: Linux Debrief
source: "[[Mikoshi/Ripperdoc/Linux/Linux|Linux]]"
tags: [ripperdoc, linux, jacked-in]
created: 2026-11-21
status: active
---

## Description

Read this before you jack in. It mirrors the [[Mikoshi/Ripperdoc/Linux/Quiz#Review Queue|Review Queue]]: start with Focus, then answer each self-check in your head before you peek.

Built from: [[2026-12-13 Linux Quiz]]

## Focus

1. `$(cmd)` command substitution ❌ 🟡 ✅ 🟡 🟡 ❌ ✅
2. `$#` guard + `exit 1` 🟡 🟡 🟡 🟡
3. `while read -r line` ❌ 🟡 🟡 🟡 ✅ (one ✅ from clearing)

## Notes

### Main track

#### `$(cmd)`: use a command's output as a value
❌ 🟡 ✅ 🟡 🟡 ❌ ✅ · last slip: `$(wc -l /etc/hosts)` again, so the file name got in

```bash
today=$(date +%F)              # 2026-12-06
n=$(wc -l < /etc/passwd)       # bare number, no file name
echo "users: $n"               # read it back with a $
```
- `$(cmd)` runs `cmd` and drops its output right there. `${var}` is a variable, not a command.
- `wc -l file` prints `42 file`. `wc -l < file` prints just `42`.
- Give it input: `$(wc -l)` with no file waits on the keyboard, so the script hangs.

> [!question]- Self-check: print each `.md` file followed by its line count.
> `for f in *.md; do echo "$f $(wc -l < "$f")"; done`

#### `$#` / `[[ -d $1 ]]`: guard the script's input, then `exit 1`
🟡 🟡 🟡 🟡 · last slip: `0]` with no space, and an unclosed `"`

```bash
if [ $# -eq 0 ]; then
    echo "usage: ./deploy.sh <target>"; exit 1
fi
[[ -d $1 ]] || { echo "not a directory: $1"; exit 1; }
```
- `exit 1` ends the script. `return` only works inside a function.
- `[` is a command: spaces inside both brackets, `[ "$#" -eq 0 ]`.
- Close every `"`. An open quote swallows the rest of the line, and bash waits at `>`.

> [!question]- Self-check: exit with `usage: ./run.sh <file>` unless exactly one argument was passed.
> `if [ $# -ne 1 ]; then echo "usage: ./run.sh <file>"; exit 1; fi`

#### `while read -r line`: loop over lines of a file
❌ 🟡 🟡 🟡 ✅ · last slip: `read` was there, but closed with `end` instead of `done`

```bash
while read -r line; do
    echo "checking $line"
done < hosts.txt
```
- `read` **is** the command `while` runs. `while -r x` has no command, so bash tries to run `-r`.
- `< file` goes after `done`, so it feeds the whole loop.
- Loops close with `done`. Never `end`.

> [!info]- New to this?
> `for` loops over words, files and ranges. `while read` loops over the **lines** of a file. `while CMD; do …; done` repeats as long as `CMD` succeeds; `read -r line` puts the next line into `line`, then fails at the end of the file, which ends the loop. One-liner: `while read -r line; do echo "$line"; done < hosts.txt`.

> [!question]- Self-check: ping each host in `hosts.txt` once.
> `while read -r h; do ping -c 1 "$h"; done < hosts.txt`

#### `a && b || c`: run on success / run on failure
❌ ✅ 🟡 🟡 · last slip: said `false || true && echo D` prints `0`

```bash
false && echo "A" || echo "B"   # B
true  && echo "C" || echo "D"   # C
make && ./run                   # run only if the build worked
```
- `&&` runs the next command on success, `||` on failure. What prints is the text, never the exit code.
- A skipped command keeps the last status: `true || x && y` skips `x` and runs `y`.
- It isn't a true if/else: if `b` fails, `c` runs too.

> [!question]- Self-check: what does `grep -q root /etc/passwd && echo yes || echo no` print?
> `yes` (root is in there, so grep exits 0)

#### `return 0` = success: function exit codes
🟡 ❌ ✅ · last slip: skipped

```bash
check() { (( $1 > 10 )) && return 0 || return 1; }
check 20 && echo "big"     # big   (returned 0 → && runs)
check 3; echo "$?"         # 1
```
- **0 = success (true)**, anything else = failure. It's the opposite of C.
- `return` prints nothing. Only `$?` shows the number.
- `return` leaves the function. `exit` ends the whole script.

> [!question]- Self-check: `is_root() { [ "$(id -u)" -eq 0 ]; }`. What does `is_root || echo "need sudo"` print for a normal user?
> `need sudo` (the test fails, so the function returns 1 and `||` runs)

#### `((counter++))`: math in bash
🟡 🟡 · last slip: fixed `<=` → `-le`, but left a bare `count++`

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

#### `find … -exec cmd {} \;`: run a command on each file found
🟡 ❌ · last slip: `find . "*.o" -exec rm`, with no `-name` and no `{} \;` · ⚡ preview

```bash
find . -name "*.tmp" -exec rm {} \;   # one rm per file
find . -name "*.tmp" -exec rm {} +    # one rm for many files, faster
find . -name "*.tmp" -delete          # built-in for this exact job
```
- The pattern needs `-name` in front. A bare `"*.o"` is read as a folder to search.
- `{}` = each path found. `\;` ends the command.

> [!question]- Self-check: `chmod 644` every `.c` file under `src/`.
> `find src -name "*.c" -exec chmod 644 {} +`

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

#### `seq` / `{1..3}`: number ranges
❌ · last slip: skipped

```bash
for i in {1..3}; do echo "n$i"; done   # n1 n2 n3
seq 0 5 15                             # 0 5 10 15 (one per line)
for i in $(seq 1 "$n"); do …; done     # variables: use seq
```
- `seq FIRST STEP LAST`: the step goes in the **middle**.
- `{a..b}` can't hold variables: `{1..$n}` stays literal. `{0..15..5}` takes a step.

> [!info]- New to this?
> `{1..3}` is brace expansion: bash rewrites it to `1 2 3` before the command runs, so `for i in {1..3}` is the same as `for i in 1 2 3`. `seq` is a separate program that prints numbers, one per line. With one argument it counts from 1 (`seq 3`), with two it's `FIRST LAST`, with three it's `FIRST STEP LAST`.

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

#### `for arg in "$@"`: loop over a script's arguments
❌ ✅ · last slip: skipped

```bash
for arg in "$@"; do
    echo "option: $arg"
done
# ./build.sh fast debug → option: fast, option: debug
```
- Keep the quotes: `"$@"` keeps `"my file"` as one argument. Bare `$@` splits it.
- `$#` = how many, `$1` = just the first, `"$@"` = all of them.

> [!info]- New to this?
> When you run `./build.sh fast debug clean`, the words after the script name are its **arguments**. `"$@"` expands to all of them. It's the same `for x in LIST` loop you use with `*.txt`; only the list changes.

> [!question]- Self-check: print `got N args`, then each argument on its own line.
> `echo "got $# args"; for a in "$@"; do echo "$a"; done`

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

#### `name() { …; }`: define and call a function
❌ ✅ · last slip: wrote `greet(arg) echo "Hello $arg"`

```bash
greet() { echo "Hello, $1"; }   # () always empty; arguments are $1, $2…
greet jt                        # Hello, jt  (no parentheses when calling)
msg=$(greet jt)                 # capture the output
```
- One-liner: a space after `{` and a `;` before `}`.
- `return N` only sets an exit code. To return text, `echo` it and capture it with `$( )`.

> [!question]- Self-check: write `die`, which prints its first argument and exits with 1.
> `die() { echo "$1"; exit 1; }`

### Kernel track

No sessions yet.

## Parked

- `awk '{print $2}'`: program in single quotes so the shell leaves `$2` alone · parked 2026-12-13
- `"$i"` / `"${i}"`: braces go after the `$`; `$1` is the script's first argument · parked 2026-12-13
- `tar -czf out.tar.gz dir/`: archive name right after `f`; no `-r`, tar recurses on its own · parked 2026-12-08
- `'$var'` stays literal, `"$var"` expands; single quotes never expand · parked 2026-12-08
- `bg`: resume a suspended job in the background; `&` only at launch · parked 2026-12-07
- `free -h`: RAM (`df -h` is disk) · parked 2026-12-07
- `chown user:group file`: the file name goes last · parked 2026-12-07
- `$?`: exit code of the last command; 0 = success · parked 2026-12-07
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

- `case … esac`: `;;` ends a branch, `*)` catch-all, `esac` closes · cleared 2026-12-12
- `if [ -f file ]; then …; else …; fi`: spaces inside `[ ]`, `fi` closes · cleared 2026-12-12
- `for f in *.txt; do …; done`: loop over files · cleared 2026-12-10
- `kill` / `kill -9`: SIGTERM 15 vs SIGKILL 9 · cleared 2026-12-09
- `du -sh * | sort -h | tail` · cleared 2026-12-09
- `tar -xzf … -C dir` · cleared 2026-12-06
- `pgrep` · cleared 2026-12-02
- `Ctrl+Z` → `jobs` → `fg` · cleared 2026-12-01
- `chmod 750`: rwx → numbers · cleared 2026-12-01
- `grep -l` · cleared 2026-12-01

## Links

- ⬆ [[Mikoshi/Ripperdoc/Linux/Linux|Linux]]
- [[Mikoshi/Ripperdoc/Linux/Quiz|Quiz]]: the live Review Queue
