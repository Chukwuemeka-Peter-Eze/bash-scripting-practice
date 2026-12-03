# Bash Scripting Fundamentals

A working log of deliberate practice in Bash shell scripting. Each script isolates one mechanism so that its behavior is easy to understand before combining patterns into larger tooling.

## Structure

```
bash-scripting-practice/
  README.md
  .gitattributes
  .gitignore
  env_vars/
    .bash.rc
  scripts/
    01-variables.sh
    02-conditionals.sh
    03-file-test-operators.sh
    04-number-comparison.sh
    05-string-comparison.sh
    06-server-config.sh
    07-user-input.sh
    08-positional-parameters.sh
    09-for-loops.sh
    10-while-loops.sh
    11-functions.sh
    12-function-return-values.sh
    original/   (my files as first written)
      00-setup.sh
      01-server-config.sh
      02-user-input.sh
      03-positional-parameters.sh
      04-loops.sh
      05-functions.sh
```

## How each script is laid out

- **Part 1** is my own practice code. Headings and notes that Bash cannot run are commented out.
- **Part 2** holds additional examples and explanations to compare against.

Running a script runs both parts, one after the other, so some output and prompts appear twice. Part 1 keeps its original behavior, including some mistakes that Part 2 corrects, so a few error messages are expected.

## Scripts

| Script | Topic | Key constructs |
|---|---|---|
| `01-variables.sh` | Plain variables and command output | `name="value"`, `$(...)` |
| `02-conditionals.sh` | Read a directory or create it | `if / else`, `-d`, `mkdir` |
| `03-file-test-operators.sh` | Inspect a file | `-f -r -w -x -s -u -g` |
| `04-number-comparison.sh` | Compare numbers | `-eq -ne -lt -le -gt -ge` |
| `05-string-comparison.sh` | Branch on a user group | `==`, `if / elif / else` |
| `06-server-config.sh` | Multiple arguments with validation | `$1`, `$2`, `$#`, `exit` |
| `07-user-input.sh` | Interactive and hidden input | `read -p`, `read -s` |
| `08-positional-parameters.sh` | How arguments reach a script | `$1`, `$2`, `$*`, `$#` |
| `09-for-loops.sh` | Loop over arguments | `for`, `"$@"` |
| `10-while-loops.sh` | Running total until `q` | `while`, `break`, `continue` |
| `11-functions.sh` | Reusable blocks with parameters | `function`, `local`, `chmod u+x` |
| `12-function-return-values.sh` | Get results from functions | `return`, `$?`, `$(...)` |

## Running the scripts

Run these from the repository root:

```bash
chmod +x scripts/*.sh

./scripts/01-variables.sh
./scripts/02-conditionals.sh
./scripts/03-file-test-operators.sh README.md
./scripts/04-number-comparison.sh 7
./scripts/05-string-comparison.sh admin
./scripts/06-server-config.sh setup-scripts admin
./scripts/07-user-input.sh
./scripts/08-positional-parameters.sh admin pierre lilian john ann
./scripts/09-for-loops.sh Peter Chukwuemeka Eze DevOps Engineer
./scripts/10-while-loops.sh
./scripts/11-functions.sh
./scripts/12-function-return-values.sh
```

Scripts `02`, `06` and `11` create files or directories in the folder you run them from.

## Environment variables

`env_vars/.bash.rc` practices shell and environment variables:

- Local versus exported variables (`export`)
- Read only variables (`readonly`)
- Variables that reference other variables, such as `LOG_DIR`
- Extending `PATH` by prepending rather than overwriting
- Array variables
- Assignment syntax: no spaces around `=`

Load it into the current shell with:

```bash
source env_vars/.bash.rc
```

Sourcing it a second time in the same shell reports a `readonly variable` error for `BUILD_VERSION`. That is the read only behavior at work.

The database values are placeholders. Real passwords and tokens should never be committed.

### User level versus system wide variables

- **User level:** `~/.bashrc` (interactive non login shells) and `~/.bash_profile` or `~/.profile` (login shells). These apply to one account.
- **System wide:** `/etc/environment`, `/etc/profile` and `/etc/profile.d/`. These apply to all users and need elevated privileges to change.

A variable exported in one user's `.bashrc` is not visible to other users, nor to services or cron jobs that do not load that file.

## Current focus

Variable scope inside functions versus the top level shell, and how running a script with `source` differs from executing it directly.

## Why this repository exists

Shell scripting is easy to pick up loosely and hard to use well. The goal here is precision: understanding what each construct does, where it breaks, and how to write a more defensible version.
