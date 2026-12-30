---
title: Linux Debrief
source: "[[Mikoshi/Ripperdoc/Linux/Linux|Linux]]"
tags: [ripperdoc, linux, jacked-in]
created: 2026-11-21
status: active
---

## Description

Read this before you jack in. It mirrors the [[Mikoshi/Ripperdoc/Linux/Quiz#Review Queue|Review Queue]]: start with Focus, then answer each self-check in your head before you peek.

Built from: [[2026-12-30 Linux Quiz]]

## Focus

1. `$#` / `[[ -d $1 ]]` guard + `exit 1` 🟡 🟡 🟡 🟡 ✅ ❌ 🟡 🟡 🟡 ✅ 🟡 🟡 ✅
2. `find … -exec cmd {} \;` 🟡 ❌ ❌ ❌ ❌ ✅ 🟡 🟡 ✅
3. `cp file{,.bak}` ❌ ❌ ✅ 🟡 🟡 ✅ (one ✅ from clearing)

## Notes

### Main track

#### `$#` / `[[ -d $1 ]]`: guard the script's input, then `exit 1`
🟡 🟡 🟡 🟡 ✅ ❌ 🟡 🟡 🟡 ✅ 🟡 🟡 ✅ · last slip: bare `$1` in `[ ! -f $1 ]`; no shebang (again)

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
🟡 ❌ ❌ ❌ ❌ ✅ 🟡 🟡 ✅ · last slip: `-exec size` with no `{} \;` at the end (again)

```bash
find . -name "*.tmp" -exec rm {} \;   # one rm per file
find . -name "*.tmp" -exec rm {} +    # one rm for many files, faster
find . -name "*.tmp" -delete          # built-in for this exact job
```
- The pattern needs `-name` in front. A bare `*.o` gets expanded by the shell first.
- `{}` = each path found. `\;` ends it (one run per file); `+` batches them into one run.
- Leave the ending off and you get ``missing argument to `-exec'``.

> [!question]- Self-check: `chmod 644` every `.c` file under `src/`.
> `find src -name "*.c" -exec chmod 644 {} +`

#### `sed -i 's/old/new/g' file`: find and replace inside a file
❌ ❌ ❌ ✅ 🟡 🟡 · last slip: left off the `g`, so only the first match on the line changed

```bash
sed 's/false/true/g' config.txt      # print the result, file unchanged
sed -i 's/false/true/g' config.txt   # change the file itself
```
- Script in single quotes first (`s/old/new/`, three slashes), file last.
- `g` = every match on the line, `-i` = edit in place.
- A typo in `old` changes nothing and gives no error. Check with `grep new file`.

> [!info]- New to this?
> `sed` reads a file line by line, applies a small script to each line and prints the result. The script `s/old/new/` means "substitute old with new". Without `g`, only the first match on each line changes. Without `-i`, the result goes to the screen and the file stays the same, so run it once without `-i` to check, then add it.

> [!question]- Self-check: change every `x86` to `arm` in `build.conf`, saving the file.
> `sed -i 's/x86/arm/g' build.conf`

#### `greet() { …; }`: write a function that reports success or failure
❌ ✅ 🟡 🟡 ✅ ✅ 🟡 · last slip: no `fi` to close the `if`; bare `$1` in `[ ]`

```bash
has_file() {
  if [ -f "$1" ]; then echo "found: $1"; return 0; fi
  echo "missing: $1"; return 1
}
has_file kernel.elf || echo "build it first"
```
- `()` stays empty, the body goes in `{ }`, and every `if` inside still needs its `fi`.
- Status = the last command's. `echo` succeeds, so say `return 1` to report failure.
- `return` leaves the function. `exit` ends the whole script.

> [!question]- Self-check: write `is_dir`, which succeeds only if its argument is a directory. Print nothing.
> `is_dir() { [ -d "$1" ]; }` (the test is the last command, so its status is the function's)

#### `cp file{,.bak}`: back up a file in one short command
❌ ❌ ✅ 🟡 🟡 ✅ · last slip: predicted only the second name; the line has `cp` and both names

```bash
cp config.yml{,.bak}   # → cp config.yml config.yml.bak
mv config.yml{.bak,}   # → mv config.yml.bak config.yml (restore)
mkdir -p src/{arch,lib}
```
- Braces expand into one word per item, each glued to the text around it.
- An empty item (`{,.bak}`) gives the bare name. Write the name once.
- Order is from, then to: `{,.bak}` backs up, `{.bak,}` restores.

> [!info]- New to this?
> Before a command runs, bash turns `X{a,b}` into two words, `Xa Xb`. So `cp linker.ld{,.bak}` becomes `cp linker.ld linker.ld.bak`: the first item is empty, so you get the plain name. It works with any command: `mkdir -p iso/{boot,modules,docs}` makes three folders, and `-p` creates `iso` too. No spaces inside the braces.

> [!question]- Self-check: what does `echo boot{,.asm,.o}` print?
> `boot boot.asm boot.o`

#### `sed '/^#/d' file`: delete or edit only some lines
🟡 🟡 🟡 ✅ · last slip: `/;/d` with no `^`, which matches `;` anywhere in the line

```bash
sed '/^#/d' app.conf               # print it without comment lines
sed '2,4d' app.conf                # print it without lines 2 to 4
sed '/^port/s/80/8080/' app.conf   # edit only lines starting with port
```
- `d` deletes the whole line. It isn't replacement text.
- `^` = only at the start of the line. Without it, the pattern matches anywhere.
- Every other line still prints. The file name goes last.

> [!question]- Self-check: a file has the lines `# net`, `port=80`, `host=box`. What does `sed '/^port/s/80/90/' file` print?
> All three lines: `# net`, `port=90`, `host=box`

#### `set -euo pipefail`: stop a script when something goes wrong
✅ ❌ ✅ 🟡 · last slip: said `rm` fails; `-u` stops before `rm` even runs

```bash
#!/usr/bin/env bash
set -euo pipefail
cat missing.txt | wc -l    # pipefail: cat failed, so stop here
echo "$nmae"               # -u: never set, so stop here
```
- `-e` = stop when a command fails.
- `-u` = stop on a variable that was never set, before the command runs.
- `-o pipefail` = a pipe fails if **any** command in it fails.

> [!info]- New to this?
> By default, bash carries on after errors. `-e` stops that, but it has two gaps. A pipe only reports its last command, so an earlier failure stays hidden until you add `pipefail`. A misspelled variable just becomes empty text, so `rm -rf "$typo/tmp"` turns into `rm -rf "/tmp"`. `-u` makes that an error instead.

> [!question]- Self-check: the script has only `set -e`. Does `false | sort` stop it?
> No. `sort` succeeds and is last in the pipe. `pipefail` would stop it.

#### `*/10 * * * *`: run a cron job every N minutes
✅ 🟡 ✅ 🟡 · last slip: `45 18 * * * 1-5`, one `*` too many

```
*/5 * * * *  /home/jt/check.sh    # every 5 minutes
5 * * * *    /home/jt/check.sh    # once an hour, at minute 5
30 4 * * 1-5 /home/jt/check.sh    # Monday to Friday at 4:30
```
- Exactly five fields: minute, hour, day of month, month, weekday. Then the command.
- A plain number = **at**. `*/N` = **every** N.

> [!question]- Self-check: run a job every 2 hours, on the hour.
> `0 */2 * * *`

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

#### `bash -x script.sh`: watch a script run line by line
❌ ✅ · last slip: didn't know it · ⚡ preview

```bash
bash -x flash.sh disk.img   # trace the whole script
set -x                      # inside a script: start tracing here
set +x                      # stop tracing
```
- Each command prints with a `+` in front, just before it runs.
- Variables are already filled in, so you see the real values.

> [!info]- New to this?
> When a script does the wrong thing, you usually want to know which commands ran and with what values. `-x` makes bash print every command before running it, so `echo "$name"` shows up as `+ echo jt`, followed by its normal output. The script itself doesn't change, and the trace goes to stderr.

> [!question]- Self-check: only the loop in the middle of a long script is broken. How do you trace just that part?
> Put `set -x` before the loop and `set +x` after it.

#### `time cmd`: how long does it take?
🟡 · last slip: wrote `timer` · ⚡ preview

```bash
time ./build.sh     # real 0m12.4s  user 0m40.1s  sys 0m3.2s
time make -j4       # goes in front of the whole command
```
- `real` = the time you waited. `user` + `sys` = CPU time.
- `time` measures. `timeout` sets a limit.

> [!question]- Self-check: is `make -j8` really faster than `make`? How do you find out?
> Run `time make` and `time make -j8` from a clean build each time, then compare `real`.

#### `timeout 30 cmd`: kill a command that takes too long
🟡 ✅ · last slip: didn't know it (`watch -n 5` was right) · ⚡ preview

```bash
timeout 10 ping box       # stop it after 10 seconds
timeout 2m make           # s, m and h work too
watch -n 5 df -h          # rerun every 5 seconds until Ctrl+C
```
- Time limit first, then the command.
- Exit status `124` means the time ran out.

> [!info]- New to this?
> `timeout` starts a command and keeps a clock running. If the command finishes in time, you get its own exit status. If not, `timeout` stops it and returns `124`. It's handy in scripts for anything that might hang, like a network check or a VM that never boots.

> [!question]- Self-check: run `make test`, but give up after 5 minutes.
> `timeout 5m make test`

### Kernel track

No sessions yet.

## Parked

- `find … -print0 | xargs -0 cmd`: plain `xargs` splits on spaces; `-print0` and `-0` as a pair keep names whole · parked 2026-12-30
- `diff <(cmd1) <(cmd2)`: `<(cmd)` stands in for a file with the command's output · parked 2026-12-28
- `${f##*/}` / `${f%.*}` / `${var:-default}`: `#` cuts from the front, `%` from the end; `:-` = default if unset or empty · parked 2026-12-28
- `cmd > /dev/null`: hides normal output, errors still show; `&>` hides both · parked 2026-12-28
- `src/` vs `/src`: a leading `/` starts from the root of the disk · parked 2026-12-28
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

- `case … esac`: `pattern)` … `;;`, `*)` goes last with `exit 1` for a bad argument, `esac` closes · cleared 2026-12-29
- `for ((i=0; i<5; i++))`: start, condition, step; variables need no `$` inside · cleared 2026-12-26
- `seq 0 5 15` / `{0..15..5}`: step in the middle for `seq`; braces can't take variables · cleared 2026-12-26
- `while true; do …; break; done`: `if` tests a command directly; `break` leaves the loop · cleared 2026-12-26
- `"$@"` / `$#`: every argument kept whole, and how many there are · cleared 2026-12-26
- `for f in *.c; do …; done`: bare glob, `"$f"` is already the full path, close every quote · cleared 2026-12-24
- `a && b || c`: each operator checks whatever ran last; a skipped command keeps the status · cleared 2026-12-24
- `${var}`: `_` is part of a name, `.` and `-` end it · cleared 2026-12-24
- `"$var"`: quoted stays one argument, bare splits on spaces · cleared 2026-12-24
- `((counter++))`: math only happens in `(( ))`; `-le`/`-lt` for numbers in `[ ]` · cleared 2026-12-21

## Links

- ⬆ [[Mikoshi/Ripperdoc/Linux/Linux|Linux]]
- [[Mikoshi/Ripperdoc/Linux/Quiz|Quiz]]: the live Review Queue
