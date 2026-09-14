# Bash Scripting Fundamentals

A working log of deliberate practice in Bash shell scripting. Each script isolates a specific mechanism (conditionals, input handling, argument parsing, loops, functions) so that the underlying behavior is easy to reason about in isolation before combining these patterns into larger tooling.

## Structure

```
bash-scripting-practice/
  README.md
  scripts/
    01-server-config.sh
    02-user-input.sh
    03-positional-parameters.sh
    04-loops.sh
    05-functions.sh
  env-vars/
```

## Scripts

### 01-server-config.sh
Exercises directory existence checks and branching logic. Tests for a config directory with `-d`, creates it when absent, and lists its contents when present. A second block simulates role based branching against a user group value passed as an argument.

Relevant constructs: `-d` test, `mkdir`, `touch`, string equality comparison, `if / elif / else`.

Known gap: the script reuses `$1` for two different purposes (config directory path and user group), which is fine for an isolated exercise but would be a readability and correctness risk in anything beyond a scratch script. A production version would take named flags or clearly separated positional arguments.

### 02-user-input.sh
Captures interactive input with `read -p`. This script echoes the captured value back to the terminal, which is intentional here for observability during practice, not a recommendation. See the inline comment in the script for the production alternative (`read -s` for anything sensitive).

### 03-positional-parameters.sh
Covers how arguments are exposed inside a script: individual positional parameters (`$1`, `$2`), the full parameter list (`$*`), and the parameter count (`$#`). This is the baseline for any script that needs to validate its own inputs before doing real work.

### 04-loops.sh
Covers two loop constructs:

- A `for` loop over `$*`, extended with a conditional check for whether each argument is an existing directory.
- A `while true` loop that accumulates a running total from user input until the sentinel value `q` is entered.

This script is also where argument handling and loop control start to interact, which is the more useful pattern to internalize than either construct in isolation.

### 05-functions.sh
Introduces function definitions as a way to decompose a script into named, reusable units rather than a single linear sequence of commands.

- `score_sum` wraps the scoring loop from script 04 into a function.
- `create_file` takes a filename and a boolean flag, creates the file, and conditionally sets the executable bit with `chmod u+x`.
- `sum` demonstrates returning a value from a function via `$?`.

Known gap: the call site for `sum` uses `result $?` instead of `result=$?`, which invokes a nonexistent command rather than assigning the return value to a variable. Left in place intentionally as a reference example of how easy this class of bug is to introduce, and as a reminder that `$?` only reliably captures exit status immediately after the command that set it.

## Current focus

Environment variables. Scripts will land in `env-vars/` once they reach the same bar as the rest of this repository (clear scope, tested behavior, comments only where they add information not already evident from the code).

## Running these scripts

```bash
chmod +x scripts/01-server-config.sh
./scripts/01-server-config.sh <argument>
```

## Why this repository exists

Shell scripting is easy to pick up loosely and hard to use well. The goal of this repository is not breadth, it is precision: understanding exactly what each construct does, where it breaks, and what the more defensible version of each script would look like in a real environment. The "known gap" notes throughout are part of that process, not an afterthought.