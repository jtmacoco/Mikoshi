---
title: Linux Debrief
source: "[[Mikoshi/Ripperdoc/Linux/Linux|Linux]]"
tags: [ripperdoc, linux, jacked-in]
created: 2026-11-21
status: active
---

## Description

Review notes built from the [[Mikoshi/Ripperdoc/Linux/Quiz#Review Queue|Review Queue]]. Read it before jacking in. Most-missed first. Answer each self-check in your head before you peek.

Built from: [[2026-12-08 Linux Quiz]]

## Notes

### Main track

#### Processes

##### `kill` / `pkill` vs `-9`: ask nicely, then force
Missed: 11-27 🟡 (wrote `kill -f`) · ✅ 11-28 · 12-01 🟡 (said `pkill` defaults to `-9`) · 12-02 🟡 (said SIGINT) · 12-03 🟡 (no number 15; "can't ignore because of the -9 flag") · ✅ 12-05 · 12-07 🟡 (why ✅, but no number 15 and `kill 4821 SIGTERM`) · ✅ 12-08 (1 of 2 to clear)

```bash
kill 1234       # SIGTERM (15): "please quit", the default
kill -9 1234    # SIGKILL: dies instantly, can't be caught or ignored
pkill -9 firefox
kill -l         # list all signals
kill -TERM 1234 # name as a flag, before the PID
```
`kill 1234 SIGTERM` is wrong: everything after `kill` without a `-` is read as a PID, so `SIGTERM` gives an error.

| Signal  | Number | Sent by                                     |
| ------- | ------ | ------------------------------------------- |
| SIGINT  | 2      | `Ctrl+C`                                    |
| SIGTERM | 15     | plain `kill` / `pkill`                      |
| SIGKILL | 9      | `kill -9`                                   |
| SIGHUP  | 1      | terminal / SSH closing (`nohup` ignores it) |

`kill` and `pkill` both default to SIGTERM. Try that first. SIGTERM lets the program **clean up** (save, release locks, delete temp files). SIGKILL skips all of that, so it can leave corrupt files or stale locks. There's no `-f` flag.

**Why SIGKILL can't be ignored:** it's never delivered to the program. The kernel removes the process directly, so there's no handler to catch it. The `-9` is just the number. The kernel is what makes it unstoppable.

> [!question]- Self-check: why can a program clean up after `kill` but not after `kill -9`?
> SIGTERM (15) is delivered and the program can catch it. SIGKILL (9) is handled by the kernel, so the program never runs again.

> [!question]- Self-check: `qemu` hangs and ignores `pkill qemu`. Next step?
> `pkill -9 qemu`

#### Loops

##### `for` loop over files
Missed: 11-27 ❌ (⚡ L4 preview) · 11-28 🟡 (⚡ L4 preview, no `;` before `done`, unquoted `$file`) · 11-30 🟡 (⚡ L4 preview, no `;` before `done` again) · 12-06 🟡 (structure right, missing closing `"`) · 12-07 ❌ (skipped) · 12-08 🟡 (all right, but closed with `end`)

A `for` loop runs the same commands once for each item in a list. Each time through, the variable holds the next item.

```bash
for VAR in LIST; do
    commands using "$VAR"
done

for f in *.txt; do echo "$f"; done     # one-liner form
for n in 1 2 3; do echo "$n"; done     # plain list
for i in {1..5}; do echo "$i"; done    # range
```
- The list is the **glob** `*.txt`, and the shell expands it into the file names. `.` is a single item.
- Read the variable with `$`: `"$f"`. Plain `f` is just the letter f.
- `do` and `done` each need a new line or `;` before them. Without it, `done` becomes one more argument and bash waits at a `>` prompt.

```bash
for f in *.sh; do chmod +x "$f"; echo "$f" done     # ❌ done is an argument to echo
for f in *.sh; do chmod +x "$f"; echo "$f"; done    # ✅
```
- The last command needs a `;` too, just like the others.
- Quote it: `"$f"`. Unquoted, `my app.log` splits into two words.
- Close every quote. `echo "checking $f; done` leaves the `"` open, so `; done` becomes part of the text and bash waits at `>`. If you see a `>` prompt, look for an open quote first.
- Loops close with `done`. Never `end` (that's Lua, Ruby or fish). Pairs: `do … done`, `if … fi`, `case … esac`.

> [!question]- Self-check: make a `.bak` copy of every `.conf` file here and print `backed up <name>` for each.
> `for f in *.conf; do cp "$f" "$f.bak"; echo "backed up $f"; done`

##### `"$i"`: read the loop variable
Missed: 12-07 🟡 (wrote `"Pass {$1}"`)

```bash
for i in {1..5}; do echo "Pass $i"; done      # ✅
for i in {1..5}; do echo "Pass ${i}"; done    # ✅ same, braces optional here
for i in {1..5}; do echo "Pass {$1}"; done    # ❌ prints "Pass {}"
```
- Use the name you picked after `for`. `$1` is the script's first argument, which is a different thing.
- Braces go **inside** the `$`: `${i}`. In `{$i}`, the `{` is printed as a plain character.
- You need `${i}` only when letters follow right after it: `"${i}th"`.

> [!question]- Self-check: print `file1.txt` through `file3.txt` with a range loop.
> `for n in {1..3}; do echo "file${n}.txt"; done`

##### `while read -r line`: loop over lines of a file
Missed: 12-07 ❌ (skipped, new)

`for` loops over words, files and ranges. `while read` loops over the **lines** of a file, one at a time.

```bash
while read -r line; do
    echo "checking $line"
done < hosts.txt

# one-liner
while read -r line; do echo "checking $line"; done < hosts.txt
```
- `while CMD; do …; done` repeats as long as `CMD` succeeds.
- `read -r line` puts the next line into `line`, then fails at the end of the file, and that ends the loop.
- `-r` keeps backslashes literal. Always add it.
- `< file` goes after `done`, so it feeds the whole loop. `read -r line < file` inside the loop would reread line 1 forever.

> [!question]- Self-check: ping each host in `hosts.txt` once.
> `while read -r h; do ping -c 1 "$h"; done < hosts.txt`

##### `for ((i=0; i<5; i++))`: C-style counting loop
Missed: 12-08 ❌ (wrote `for i in range(0..4)`)

Bash has no `range()`. There are three ways to count:

```bash
for ((i=0; i<5; i++)); do echo "$i"; done   # C-style: start; condition; step
for i in {0..4}; do echo "$i"; done         # brace range (no variables inside)
for i in $(seq 0 4); do echo "$i"; done     # seq: works with variables
```
- C-style needs **double** parentheses. Inside `(( ))` you can skip the `$` and use `i++`.
- `{0..$n}` won't expand. Use C-style or `seq` when the end is a variable.

> [!question]- Self-check: count from 10 down to 1.
> `for ((i=10; i>=1; i--)); do echo "$i"; done` (or `for i in {10..1}`)

##### `((counter++))`: math in bash
Missed: 12-08 🟡 (bare `counter++` in a `while true` loop, so it looped forever; `==` instead of `-eq`)

Bash treats every word as a command or a string. Math only happens inside `(( ))` or `$(( ))`.

```bash
counter=1
while [ "$counter" -le 5 ]; do
    echo "$counter"
    ((counter++))                # or: counter=$((counter + 1))
done
```
- Bare `counter++` → `counter++: command not found`, and the value never changes.
- `(( ))` does the math. `$(( ))` does the math **and** returns the result: `total=$((a + b))`.
- Compare numbers in `[ ]` with `-eq -ne -lt -le -gt -ge`. `==` compares strings. Inside `(( ))` you can use `<`, `==` and so on.

> [!question]- Self-check: add 1 to `n` and print it, in one line.
> `((n++)); echo "$n"` (or `n=$((n + 1)); echo "$n"`)

#### case

##### `case … esac`: pick a branch by matching a value
Missed: 12-07 ❌ (skipped, new)

`case` compares one value against patterns and runs the first match. It's cleaner than a stack of `if`/`elif` when one variable has several possible values.

```bash
case "$1" in
    start)        echo "starting" ;;
    stop|halt)    echo "stopping" ;;
    *)            echo "usage: $0 start|stop" ;;
esac
```
- `pattern)` opens a branch. `|` means "or".
- `;;` ends a branch. Leaving it out is a syntax error (it's optional only on the last branch).
- `*)` is the catch-all, like `else`.
- `esac` closes it (case backwards), like `fi` for `if`. Never `done`: that word is only for loops.

> [!question]- Self-check: two bugs in `case $1 in a) echo A b) echo B;; done`?
> No `;;` after `echo A`, and it should close with `esac`, not `done`.

#### Command substitution

##### `$(cmd)`: use a command's output as a value
Missed: 12-06 ❌ (hint, then skipped; hadn't used `date`) · 12-07 🟡 (`$( )` right; plain `wc`, `echo count`) · ✅ 12-08 (1 of 2 to clear)

`$(cmd)` runs `cmd` and swaps its output into that spot, as if you'd typed it there. Use it to store output in a variable or drop it into a string.

```bash
today=$(date +%F)              # 2026-12-06
echo "Kernel: $(uname -r)"     # Kernel: 7.2.6-arch2-1
n=$(ls *.log | wc -l)          # how many .log files
tar -czf "backup-$(date +%F).tar.gz" notes/
```
- `date` on its own prints the full date and time. `+%F` = `YYYY-MM-DD`, `+%H:%M` = hour:minute.
- Backticks (`` `date` ``) mean the same thing in older scripts. `$( )` is easier to read and nests.
- Quote it when the output might contain spaces: `"$(cmd)"`.
- Don't confuse it with `${var}`: curly braces = a variable, round brackets = run a command.
- To read the value back, put a `$` in front: `echo "$count"`. `echo count` prints the word `count`.
- `wc` alone prints lines, words and bytes. `wc -l` = lines only.

> [!question]- Self-check: put the current kernel release into a variable called `kver`.
> `kver=$(uname -r)`

#### Functions

##### `name() { …; }`: define and call a function
Missed: 12-08 ❌ (wrote `greet(arg) echo "Hello $arg"`)

A function is a named group of commands that you call like any other command. Bash functions **never list parameters**. The arguments show up as `$1`, `$2` and so on, just like a script's.

```bash
greet() {
    local name="$1"          # optional: give $1 a readable name
    echo "Hello, $name"
}

greet jt                     # → Hello, jt   (no parentheses when calling)
msg=$(greet jt)              # capture the output
```
- The `()` is always empty. The body goes in `{ }`.
- One-liner: `greet() { echo "Hello, $1"; }`. Leave a space after `{` and put a `;` before `}`.
- `return N` only sets an exit code (0–255). To return text, `echo` it and capture it with `$( )`.
- `local` keeps a variable inside the function.

> [!question]- Self-check: write `die` that prints its first argument and exits with 1.
> `die() { echo "$1"; exit 1; }`

#### Exit codes

##### `a && b || c`: run on success / run on failure
Missed: 12-07 ❌ (answered with exit codes `1`, `0`, `15` instead of the printed text) · ✅ 12-08 (1 of 2 to clear)

Every command exits with a code: `0` = success, non-zero = failure. `&&` and `||` look at that code to decide whether the **next** command runs. What appears on screen is whatever the commands that ran print.

```bash
false && echo "A" || echo "B"   # B   (false fails → skip A → run B)
true  && echo "C" || echo "D"   # C   (true works → run C → C worked → skip D)
make && ./run                   # run only if the build worked
cd build || exit 1              # bail if the folder isn't there
ls /nope; echo $?               # 2   (any non-zero = failure)
```
- `&&` = "and then, if that worked". `||` = "or else, if that failed".
- The exit code is never printed unless you `echo $?`.
- `15` is a signal number (SIGTERM), not an exit code.
- `a && b || c` isn't a true if/else: if `b` fails, `c` runs too.

> [!question]- Self-check: what does `grep -q root /etc/passwd && echo yes || echo no` print?
> `yes` (root is in there, so grep exits 0)

#### Conditionals

##### `if [ -f file ]`: run something only if a file exists
Missed: 12-03 ❌ (⚡ L4 preview, wrote `fi config.yaml; echo "found"; done`) · 12-06 🟡 (structure right; `[-d build]` with no spaces, `exec "mkdir build"`) · ✅ 12-08 (1 of 2 to clear)

`if` runs a test. If the test passes (exit code 0), the `then` part runs. Otherwise the `else` part runs. `fi` (`if` backwards) closes it.

```bash
if [ -f config.yaml ]; then
    echo "found"
else
    echo "missing"
fi

# one-liner form
if [ -f config.yaml ]; then echo found; else echo missing; fi
```

| Test      | True if                         |
| --------- | ------------------------------- |
| `-f path` | it exists and is a regular file |
| `-d path` | it exists and is a directory    |
| `-e path` | anything exists there           |
| `-z "$v"` | the string is empty             |

- `[` is a command, so it needs spaces: `[ -f x ]`, not `[-f x]`.
- `then` needs a `;` or a new line before it, just like `do` in a loop.
- Don't mix in loop words: loops use `do … done`, `if` uses `then … fi`.
- Inside `then`/`else`, write the command as you'd type it: `mkdir build`. No `exec`, no quotes around the whole thing. `exec` replaces the shell, and `"mkdir build"` looks for one program with a space in its name.
- Shortcut: `[ -d build ] || mkdir build`, or simply `mkdir -p build`.

> [!question]- Self-check: print `no build dir` if `build/` doesn't exist.
> `if [ ! -d build ]; then echo "no build dir"; fi` (or `[ -d build ] || echo "no build dir"`)

#### Disk usage

##### `du -sh * | sort -h`: what's eating the space
Missed: 11-19 ❌ · 11-28 🟡 (no `*`, `sort -rn`) · ✅ 11-30 · 12-03 🟡 (`du -ah`, no `tail -3`) · 12-05 🟡 (`du -sh ~`, one total for all of home) · ✅ 12-06 (1 of 2 to clear)

```bash
du -sh * | sort -h    # biggest last
```
`du` sums up everything inside each folder, which `ls -lh` doesn't do. `-s` gives one total per item, `-h` makes sizes readable, and `sort -h` understands `K`/`M`/`G`.

Without `*` you get one total for the whole folder. `sort -n` ignores the units (`900K` sorts above `2G`), and `-r` puts the biggest first. `-a` lists **every file** in the whole tree, so don't use it here. Add `| tail -3` to keep only the 3 biggest.

For another folder, glob **inside** it: `du -sh ~/*`. `du -sh ~` is one line (home's total), so there's nothing to sort.

> [!question]- Self-check: show only the 3 biggest items here.
> `du -sh * | sort -h | tail -3`

> [!question]- Self-check: the 5 biggest things in `/var`, without `cd`.
> `sudo du -sh /var/* | sort -h | tail -5`

#### Users & system

##### `hostname`: which machine am I on?
Missed: 12-02 ❌ (answered `whoami`) · 12-03 🟡 (answered `uname` / `uname -a`)

```bash
hostname     # box2
whoami       # jt (your user, can be the same on every box)
uname -n     # same as hostname
uname        # Linux (kernel name, not the machine)
```
Your prompt usually shows both as `user@host`. `whoami` = who, `hostname` = which machine, `uname` = which kernel.

> [!question]- Self-check: three SSH tabs are all logged in as `jt`. How do you tell them apart?
> `hostname`

##### `uptime`: how long it's been up, and how busy
Missed: 12-05 ❌ (answered `uname -a`) · 12-06 🟡 (`uptime -a`; there's no `-a`)

```bash
uptime      #  10:42:07 up 3 days,  2:15,  2 users,  load average: 0.52, 0.48, 0.41
uptime -p   # up 3 days, 2 hours
```
Just `uptime`, no flags. `-a` belongs to `uname`, and `uptime -a` errors out.

The load average is how many processes were running or waiting, averaged over 1, 5 and 15 minutes. Compare it with your core count (`nproc`).

| Command | Answers |
|---|---|
| `uptime` | how long it's been **up**, and the load |
| `uname` | which **kernel** (`-r` release, `-m` arch) |
| `hostname` | which **machine** |
| `whoami` | which **user** |

> [!question]- Self-check: the box feels slow. One command to see whether the load has been high for the last 15 minutes.
> `uptime` (the third load number)

#### find -exec (L5 preview)

##### `find … -exec cmd {} \;`: run a command on each file found
Missed: 12-07 🟡 (⚡ L5 preview, `-exec rm` with no `{} \;`) · 12-08 ❌ (⚡ L5 preview, `find . "*.o" -exec rm`: no `-name`, no `{} \;`)

```bash
find . -name "*.tmp" -exec rm {} \;    # one rm per file
find . -name "*.tmp" -exec rm {} +     # one rm for many files, faster
find . -name "*.tmp" -delete           # built-in for this exact job
```
- The pattern needs `-name` (or `-iname`) in front. A bare `"*.o"` is read as a folder to search.
- `{}` is replaced by each path that `find` matches.
- `\;` ends the command. The `\` stops the shell from treating `;` as its own separator.
- `+` packs many paths into one command, like `xargs`.

> [!question]- Self-check: `chmod 644` every `.c` file under `src/`.
> `find src -name "*.c" -exec chmod 644 {} +`

### Kernel track

No sessions yet.

## Parked
Out of the queue for now (it was full). Not quizzed, not cleared.

##### `tar -czf`: create a compressed archive
Parked 2026-12-08
Missed: 12-02 🟡 (wrote `tar -czvf -r notes-backup.tar.gz notes`) · ✅ 12-05 (1 of 2 to clear)

```bash
tar -czf notes-backup.tar.gz notes/       # ✅
tar -czvf -r notes-backup.tar.gz notes    # ❌ creates an archive named "-r"
```
`f` grabs the **next word** as the archive name, so the name must come right after the flags. tar always recurses into directories, so it doesn't need `-r`. In tar, `-r` means **append**. The `-r` habit comes from `cp -r`, `rm -r` and `zip -r`.

> [!question]- Self-check: pack `src/` and `Makefile` into `kernel.tar.gz`.
> `tar -czf kernel.tar.gz src/ Makefile`

##### `'single'` vs `"double"` vs no quotes
Parked 2026-12-08
Missed: 12-05 ❌ (⚡ L4 preview, said `echo '$name' "$name" $name` prints `jt jt jt`) · ✅ 12-06 (1 of 2 to clear)

```bash
name="jt"
echo '$name' "$name" $name    # $name jt jt
```

| Quotes | `$var` expands? | Spaces kept? |
|---|---|---|
| `'single'` | ❌ literal text | ✅ |
| `"double"` | ✅ | ✅ one word |
| none | ✅ | ❌ split on spaces, globs expand |

Default to `"$var"`. Use `'...'` when you want the exact text, like `grep '^$'`, `awk '{print $1}'` or `sed 's/a/b/'`, so the shell doesn't touch the `$`.

> [!question]- Self-check: `f="my notes.txt"`. Why does `rm $f` fail, and what's the fix?
> Unquoted, it splits into `my` and `notes.txt`. Use `rm "$f"`.

##### `$#` / `-z "$1"`: check that an argument was passed
Parked 2026-12-08
Missed: 12-06 🟡 (used `-n`, no `;` before `return`, `return` instead of `exit`)

```bash
#!/usr/bin/env bash
if [ $# -eq 0 ]; then
    echo "usage: ./deploy.sh <target>"
    exit 1
fi
echo "deploying to $1"
```

| Variable | Holds |
|---|---|
| `$0` | the script's name |
| `$1`, `$2` | first, second argument |
| `$#` | how many arguments |
| `$@` | all of them (loop over with `"$@"`) |

- `-z "$1"` = empty (true when nothing was passed). `-n "$1"` = **not** empty, the opposite.
- `exit 1` ends the script with a failure code. `return` only works inside a function or a sourced file.
- In a one-liner, each command needs its own `;`: `echo "usage"; exit 1; fi`.

> [!question]- Self-check: exit with `usage: ./run.sh <file>` unless exactly one argument was passed.
> `if [ $# -ne 1 ]; then echo "usage: ./run.sh <file>"; exit 1; fi`

##### `whatis`: one-line description of a command
Parked 2026-11-21
Missed: 11-18 ❌ · ✅ 11-18 (1 of 2 to clear)

`whatis grep` prints the one-line summary from the man page. `apropos word` searches those summaries for commands.

##### `touch` on an existing file
Parked 2026-11-21
Missed: 11-18 ❌ · ✅ 11-18 (1 of 2 to clear)

`touch` creates a file if it's missing. If the file exists, it only updates the timestamp. The contents are left alone.

##### `>>` append vs `>` overwrite
Parked 2026-11-27
Missed: 11-17 🟡 · ✅ 11-18 (1 of 2 to clear)

```bash
echo hi >  log.txt    # wipe file, write "hi"
echo hi >> log.txt    # add "hi" to the end
```

> [!question]- Self-check: you run `date > log.txt` three times. How many lines are in the file?
> One. `>` empties the file every time.

##### `ls -A`: hidden files, without `.` and `..`
Parked 2026-11-27
Missed: 11-18 🟡 · ✅ 11-18 (1 of 2 to clear)

`-a` shows everything, including `.` and `..`. `-A` shows hidden files but skips those two.

> [!question]- Self-check: `ls -a` vs `ls -A` in an empty folder?
> `-a` shows `.  ..`, `-A` shows nothing.

##### `grep -rn`: recursive with line numbers
Parked 2026-11-28
Missed: 11-19 ❌ · ✅ 11-20 (1 of 2 to clear)

```bash
grep -rn "TODO" .
```
`-r` searches every file under the folder, and `-n` adds the line number to each match.

> [!question]- Self-check: what does `-n` add to the output?
> `file:LINE:` before each match.

##### `grep -c`: count matching lines
Parked 2026-11-30
Missed: 11-23 ❌ · ✅ 11-24 (1 of 2 to clear)

```bash
grep -c "ERROR" app.log            # number of lines with ERROR
grep "ERROR" app.log | wc -l       # same thing
grep -o "ERROR" app.log | wc -l    # every match, even 2 on one line
```
`-c` = count. `-n` = line numbers in front of each match, which still prints every line.

> [!question]- Self-check: how many lines in `/etc/passwd` end in `bash`?
> `grep -c 'bash$' /etc/passwd`

##### `2> file`: save only the errors
Parked 2026-11-30
Missed: 11-24 ❌ · ✅ 11-24 drill (1 of 2 to clear)

```bash
make 2> errors.log          # errors → file, progress stays on screen
make > /dev/null            # hide progress, see only errors
make > out.log 2> err.log   # each stream in its own file
```
Pick the stream: `>` (or `1>`) = stdout only, `2>` = stderr only, `> f 2>&1` or `&> f` = both. `2>&1 | tee` merges them, so it can't separate anything.

> [!question]- Self-check: run `./build.sh` with progress in `out.log` and errors in `err.log`.
> `./build.sh > out.log 2> err.log`

##### `grep -E`: match this or that
Parked 2026-11-30
Missed: 11-21 🟡 · ✅ 11-25 (1 of 2 to clear)

```bash
grep -iE 'warn|error' kern.log
grep -i -e warn -e error kern.log   # same result
```
Plain grep treats `|` as a literal character. `-E` makes it mean "or". Put the whole pattern inside one pair of single quotes.

> [!question]- Self-check: lines with `fail` or `panic` in `dmesg` output, any case.
> `dmesg | grep -iE 'fail|panic'`

##### `sort -o f f`: don't redirect into the file you're reading
Parked 2026-12-01
Missed: 11-23 ❌ · ✅ 11-26 (1 of 2 to clear)

```bash
sort names.txt > names.txt        # ❌ file ends up empty
sort -o names.txt names.txt       # ✅ sort writes it safely
sort names.txt > tmp && mv tmp names.txt   # ✅ works for any command
```
The shell sets up `> names.txt` **before** the command runs, and `>` truncates the file to zero bytes. Then `sort` reads an empty file. `>>` doesn't fix it: it appends the sorted copy after the original lines.

> [!question]- Self-check: strip blank lines from `list.txt` in place with grep.
> `grep -v '^$' list.txt > tmp && mv tmp list.txt`

##### `rm -i`: ask before deleting
Parked 2026-12-02
Missed: 11-18 ❌ · ✅ 11-18 (1 of 2 to clear)

`rm -i file` asks `remove file?` before each delete. `rm -I` asks once for big deletes.

> [!question]- Self-check: delete every `.o` file here, but confirm each one.
> `rm -i *.o`

##### `export`: let child processes see a variable
Parked 2026-12-01
Missed: 11-27 🟡 (tried `echo $MYVAR > hello`) · ✅ 11-28 (1 of 2 to clear)

```bash
MYVAR=hello                 # shell variable: this shell only
bash -c 'echo "[$MYVAR]"'   # []
export MYVAR                # now an environment variable
bash -c 'echo "[$MYVAR]"'   # [hello]

CC=clang make               # one-off: set it for a single command
```
Scripts, `make` and `bash -c` all run as **child processes**, and they only inherit exported variables. `>` writes to a *file*, not a variable.

> [!question]- Self-check: your script can't see `$BUILD_DIR`, even though `echo $BUILD_DIR` works in your shell. Fix it.
> `export BUILD_DIR` (or run it as `BUILD_DIR=... ./script.sh`)

##### `--help | grep` / `man` then `/word`: find a flag
Parked 2026-12-03
Missed: 11-18 ❌

```bash
ls --help | grep -i size    # → -S sort by size
man ls    # then type /size, press n for the next match
```
`apropos` finds *commands*, not flags.

> [!question]- Self-check: find the `grep` flag that counts matches.
> `grep --help | grep -i count` → `-c`

##### `^$`: regex anchors (empty line)
Parked 2026-12-05
Missed: 11-26 🟡

In a grep pattern, `^` = start of line and `$` = end of line. `$` is not a literal dollar sign.

```bash
grep -v '^$' f       # drop empty lines
grep -vc '^$' f      # count non-empty lines
grep '^#' f          # lines starting with #
grep 'bash$' f       # lines ending in bash
grep '\$HOME' f      # a literal $: escape it
```

> [!question]- Self-check: show `nginx.conf` without comments or blank lines.
> `grep -v '^#' nginx.conf | grep -v '^$'` (or `grep -vE '^(#|$)' nginx.conf`)

##### `tar -tf`: look inside before you extract
Parked 2026-12-05
Missed: 11-28 ❌

`tar` bundles many files into one archive, and `.gz` means it's also compressed. You pick **one action** letter, then `f` and the archive's name.

| Letter | Meaning |
|---|---|
| `-c` | Create an archive |
| `-x` | Extract it |
| `-t` | List what's inside, extract nothing |
| `-z` | gzip (for `.tar.gz`; modern tar detects it when reading) |
| `-f` | The next word is the archive's **file name** |

```bash
tar -czf proj.tar.gz proj/    # create
tar -tf  proj.tar.gz          # list
tar -xzf proj.tar.gz          # extract here
tar -xzf proj.tar.gz -C /tmp  # extract somewhere else
```
List first: an archive with no top-level folder dumps its files into your current directory and can overwrite what's there. Keep `f` last, right before the name.

> [!question]- Self-check: does `src.tar.gz` contain a `Makefile`? Don't extract it.
> `tar -tf src.tar.gz | grep Makefile`

##### `id`: your user ID and groups
Parked 2026-12-06
Missed: 11-30 ❌ (didn't know it) · ✅ 12-01 (1 of 2 to clear)

Linux tracks users and groups by number. `id` shows yours, which helps when you get "permission denied".

```bash
id          # uid=1000(jt) gid=1000(jt) groups=1000(jt),998(wheel)
id -u       # just the user ID (0 = root)
id bob      # someone else's
whoami      # just your name
groups      # just your group names
```

> [!question]- Self-check: are you in the `docker` group?
> `id` (or `groups`) and look for `docker`

##### `bg`: resume a suspended job in the background
Parked 2026-12-07
Missed: 12-01 ❌ (wrote `fg &`) · ✅ 12-01 #2 (1 of 2 to clear)

```bash
make            # running in the foreground
# Ctrl+Z        → [1]+ Stopped  make
bg              # keeps building, you get the prompt back
jobs            # [1]+ Running  make &
fg              # pull it back to the foreground
```
`fg` = foreground, `bg` = background. `&` only works when you **start** a command (`make &`). It can't be added to a job that's already paused.

> [!question]- Self-check: you started `./long_test.sh` without `&` and want your shell back without killing it.
> `Ctrl+Z`, then `bg`

##### `chown user:group file`: change the owner
Parked 2026-12-07
Missed: 12-01 🟡 (no file name) · ✅ 12-02 (1 of 2 to clear)

```bash
sudo chown jt:devs server.log   # owner jt, group devs
sudo chown :devs server.log     # group only
sudo chown -R jt:devs proj/     # whole tree
```
The target goes **last**, just like `chmod`. Without it you get `missing operand`. Changing a file you don't own needs `sudo`.

> [!question]- Self-check: give user `www` and group `www` ownership of everything under `/srv/site`.
> `sudo chown -R www:www /srv/site`

##### `free -h`: how much RAM is left
Parked 2026-12-07
Missed: 12-01 ❌ (answered `df -h`) · ✅ 12-02 (1 of 2 to clear)

```bash
free -h     # RAM + swap, human-readable
df -h       # disk space per filesystem (not RAM)
```
Read the `available` column, not `free`. Linux uses spare RAM as disk cache and gives it back on demand, so `free` always looks low.

> [!question]- Self-check: the machine is swapping. Check how much RAM and swap are used.
> `free -h`

##### `uname`: kernel and architecture
Parked 2026-12-07
Missed: 11-30 ❌ (didn't know it) · ✅ 12-01 (1 of 2 to clear)

`uname` ("unix name") tells you which kernel and machine you're on. On its own it just prints `Linux`. Flags ask for more.

```bash
uname -a    # everything: kernel, hostname, version, architecture
uname -r    # kernel release only, like 6.9.1-arch1-1
uname -m    # architecture only, like x86_64
```
You'll use `-r` for kernel modules: `/lib/modules/$(uname -r)/build`.

> [!question]- Self-check: print only the kernel release.
> `uname -r`

##### `$?`: did the last command work?
Parked 2026-12-07
Missed: 12-01 #2 🟡 (⚡ L4 preview, knew non-zero = error, not what `$?` is) · ✅ 12-02 (⚡ preview, 1 of 2 to clear)

Every command finishes with an **exit code**: `0` = success, anything else = failure. `$?` holds the code from the command that just finished.

```bash
ls /nope; echo $?     # 2
ls /;     echo $?     # 0
make && ./run         # run only if make exited 0
make || echo "build failed"
```
`$?` is overwritten by every command, including `echo`. Save it right away with `rc=$?` if you need it later.

> [!question]- Self-check: run `grep -q TODO main.c` and print `found` only if it matched.
> `grep -q TODO main.c && echo found` (or check `[ $? -eq 0 ]`)

## Cleared
Last 10 only.
- `tar -xzf … -C dir` — cleared 2026-12-06
- `pgrep` — cleared 2026-12-02
- `Ctrl+Z` → `jobs` → `fg` — cleared 2026-12-01
- `chmod 750` (rwx → numbers) — cleared 2026-12-01
- `grep -l` — cleared 2026-12-01
- `2>&1` — cleared 2026-11-27
- `find ~ -type f -name/-size/-mtime` — cleared 2026-11-27
- `Ctrl+R` — cleared 2026-11-26
- `cut -d -f` — cleared 2026-11-25
- `sort | uniq -c | sort -nr` — cleared 2026-11-25

## Links

- ⬆ [[Mikoshi/Ripperdoc/Linux/Linux|Linux]]
- [[Mikoshi/Ripperdoc/Linux/Quiz|Quiz]]: the live Review Queue
