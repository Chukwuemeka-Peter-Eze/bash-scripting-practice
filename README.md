# Bash Scripting Practice

A hands-on Bash scripting repository covering shell fundamentals, environment
variables, process inspection, and practical application-management tasks. The
scripts reflect a learning-by-building approach: small exercises first, followed
by operational tasks that combine several Bash concepts.

The repository is organized so that each topic has a clear home, scripts are easy
to locate, and generated output is kept out of version control.

## Repository structure

```text
bash-scripting-practice/
├── README.md
├── .gitattributes
├── .gitignore
├── env_vars/
│   └── .bash.rc
├── docs/
│   └── REPOSITORY-GUIDE.md
├── logs/
│   ├── .gitkeep
│   └── README.md
└── scripts/
    ├── fundamentals/
    │   ├── 01-variables.sh
    │   ├── 02-conditionals.sh
    │   ├── 03-file-test-operators.sh
    │   ├── 04-number-comparison.sh
    │   ├── 05-string-comparison.sh
    │   ├── 06-server-config.sh
    │   ├── 07-user-input.sh
    │   ├── 08-positional-parameters.sh
    │   ├── 09-for-loops.sh
    │   ├── 10-while-loops.sh
    │   ├── 11-functions.sh
    │   └── 12-function-return-values.sh
    ├── process-management/
    │   ├── user_processes.sh
    │   └── sorted_user_processes.sh
    └── application-management/
        ├── install_java.sh
        ├── start_node_app.sh
        ├── node_app.sh
        └── node_app_status.sh
```

## What's included

### 1. Bash fundamentals

| Script | Topic | What it practices |
|---|---|---|
| `01-variables.sh` | Variables | Assignments, variable expansion, command substitution |
| `02-conditionals.sh` | Conditionals | Directory checks, `if` / `else`, creating directories |
| `03-file-test-operators.sh` | File tests | `-e`, `-f`, `-r`, `-w`, `-x`, `-s`, `-u`, `-g` |
| `04-number-comparison.sh` | Numeric comparisons | `-eq`, `-ne`, `-lt`, `-le`, `-gt`, `-ge` |
| `05-string-comparison.sh` | String comparisons | Comparing values and branching with `if` / `elif` / `else` |
| `06-server-config.sh` | Script arguments | Multiple positional arguments, validation, directory setup |
| `07-user-input.sh` | User input | `read -r`, prompts, hidden password input |
| `08-positional-parameters.sh` | Positional parameters | `$1`, `$2`, `$*`, `$#` |
| `09-for-loops.sh` | For loops | Iterating over `"$@"` and checking directories |
| `10-while-loops.sh` | While loops | Input loops, arithmetic, `break`, `continue` |
| `11-functions.sh` | Functions | Parameters, local variables, file creation, permissions |
| `12-function-return-values.sh` | Function results | Exit statuses, `$?`, command substitution |

### 2. Process management

| Script | Purpose |
|---|---|
| `user_processes.sh` | Lists processes owned by the current user |
| `sorted_user_processes.sh` | Sorts the current user's processes by CPU or memory and limits the displayed results |

### 3. Application management

| Script | Purpose |
|---|---|
| `install_java.sh` | Updates APT package metadata, installs the default JDK, and checks the Java version |
| `start_node_app.sh` | Checks Node.js/npm, downloads and extracts the sample app, installs dependencies, and starts it in the background |
| `node_app.sh` | Accepts a log directory, exports application environment variables, and runs the Node.js application |
| `node_app_status.sh` | Checks Node.js/npm, starts the app if needed, checks its HTTP response, and inspects the listening Windows process |

### 4. Environment variables

`env_vars/.bash.rc` demonstrates:

- Shell-local variables and exported environment variables
- Read-only variables
- Arrays
- Referencing one variable from another
- Extending `PATH`
- Boolean-style values
- Placeholder database configuration values

Load it into the current Bash session from the repository root:

```bash
source env_vars/.bash.rc
```

Because `BUILD_VERSION` is declared with `readonly`, sourcing the file again in the
same shell can report that the variable is already read-only. This is expected for
this exercise.

## Getting started

### Requirements

- Bash 4 or later is recommended.
- Linux, WSL, or Git Bash for most exercises.
- Some scripts require utilities such as `ps`, `awk`, `sort`, `head`, `curl`, and `tar`.
- `install_java.sh` requires a Debian/Ubuntu-based environment with `apt`.
- The Node.js exercises require Node.js and npm. The status script additionally
  uses `netstat.exe` and `tasklist.exe`, so that process-inspection section targets
  a Windows/WSL environment.

### Clone the repository

```bash
git clone <your-repository-url>
cd bash-scripting-practice
```

### Make scripts executable

```bash
chmod +x scripts/fundamentals/*.sh
chmod +x scripts/process-management/*.sh
chmod +x scripts/application-management/*.sh
```

### Run the fundamentals

Run commands from the repository root:

```bash
./scripts/fundamentals/01-variables.sh
./scripts/fundamentals/02-conditionals.sh
./scripts/fundamentals/03-file-test-operators.sh README.md
./scripts/fundamentals/04-number-comparison.sh 7
./scripts/fundamentals/05-string-comparison.sh admin
./scripts/fundamentals/06-server-config.sh setup-scripts admin
./scripts/fundamentals/07-user-input.sh
./scripts/fundamentals/08-positional-parameters.sh admin pierre lilian john ann
./scripts/fundamentals/09-for-loops.sh Peter "Chukwuemeka Eze" "DevOps Engineer"
./scripts/fundamentals/10-while-loops.sh
./scripts/fundamentals/11-functions.sh
./scripts/fundamentals/12-function-return-values.sh
```

### Run process-management exercises

```bash
./scripts/process-management/user_processes.sh
./scripts/process-management/sorted_user_processes.sh
```

### Run application-management exercises

```bash
./scripts/application-management/install_java.sh
./scripts/application-management/start_node_app.sh
./scripts/application-management/node_app.sh "$HOME/application-logs"
./scripts/application-management/node_app_status.sh
```

The application scripts assume the sample Node.js project is located at
`$HOME/node-app/package` after setup. Review each script and confirm its paths,
environment variables, and external download source before running it.

## Important operational notes

- **Credentials:** The database values in the Node.js examples are demonstration
  values only. Replace them with safe local test values when required. Never commit
  real passwords, API keys, tokens, or production secrets.
- **Side effects:** Some exercises create directories/files, install packages,
  download an application archive, or start a background process. Understand these
  actions before execution.
- **Platform differences:** `node_app_status.sh` uses Windows commands for port
  and process inspection. On Linux-only systems, those commands need Linux
  equivalents such as `ss -ltnp` and `ps`.
- **Logs:** Runtime logs are intentionally excluded from Git. Use the `logs/`
  directory locally, but do not commit generated log files unless they have been
  reviewed and sanitized.
- **Learning scripts:** These are practice exercises, not production-ready
  automation. Production scripts should add stronger input validation, dependency
  checks, error handling, logging, configuration management, and secret handling.

## Repository maintenance

The repository keeps one maintained version of each exercise. The duplicate
`sorted_user_processes_2.sh` was consolidated into `sorted_user_processes.sh`,
which includes both sorting options and a user-selected output limit. The
`original/` folder was removed because it duplicated the numbered fundamentals
scripts.

Keep future exercises in the relevant topic directory. Use descriptive file names,
quote variable expansions, validate external input, and document assumptions that
affect how a script runs.

## Learning objective

The goal is to build practical Bash fluency for cloud, DevOps, and systems work:
understand shell behavior, automate repeatable tasks, inspect processes, manage
application startup, and develop the habits needed to write scripts that are
predictable and maintainable.
