---
title: Bash Quoting
source: "[[Netrunner]]"
tags: [netrunner, linux]
type: concept
created: 2026-12-24
---

## What is Bash Quoting

Before a command runs, bash replaces `$var` with its value, then splits that value on spaces into separate arguments. Quotes decide which of those two steps happen.

| Written as | Expands `$var`? | Splits on spaces? |
|---|---|---|
| `$var` | Yes | Yes |
| `"$var"` | Yes | No |
| `'$var'` | No | No |

---

## Analogy

Double quotes are a shipping box: whatever is inside travels as one package. Single quotes are a photo of the label: you get exactly what's written, never the contents.

---

## Example / Usage

```bash
dir="boot files"
mkdir $dir        # two folders: boot, files
mkdir "$dir"      # one folder: boot files
echo '$dir'       # $dir
```

Braces mark where a variable's name ends. A name is letters, digits and `_`:

```bash
os="arch"; rel="12"
echo "$os_$rel"     # 12: $os_ is a different, unset variable
echo "${os}_$rel"   # arch_12
echo "$os.$rel"     # arch.12: . ends the name
```

---

## When to Use

- **`"$var"`**: the default, every time. Same for `"$1"`, `"$@"` and `"$(cmd)"`.
- **`'text'`**: when `$` must stay literal, like `awk '{print $2}'`.
- **`"${var}"`**: when a letter, digit or `_` follows the name.

---

## Watch Out For

- An empty bare `$x` vanishes, so `[ $x = y ]` becomes `[ = y ]` and errors. `[[ ]]` doesn't split variables.
- Leave globs bare: `*.c` matches files, `"*.c"` is literal text.
- An unset variable expands to nothing, silently. `set -u` makes it an error.
- An unclosed quote swallows the lines after it. `bash -n script.sh` catches it without running anything.

---

## Links

- ⬆ [[Netrunner]]
- [[Netrunner/Quick Hacks/Linux|Linux Quick Hack]]: the one-line versions
