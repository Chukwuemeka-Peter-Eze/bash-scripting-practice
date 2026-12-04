# Repository Guide

## Learning approach

The repository is organized from foundational Bash syntax to practical system and
application-management exercises. Each script is intended to be read, run, and
modified while learning.

## Script safety and execution

- Read a script before running it, especially when it uses `sudo`, downloads files,
  creates directories, or starts a background process.
- Run scripts from a Bash environment such as Linux, WSL, or Git Bash where the
  required commands are available.
- Some exercises use Linux utilities; the Node.js status exercise also calls
  Windows executables (`netstat.exe` and `tasklist.exe`) and is intended for the
  user's Windows/WSL setup.
- The Java installer uses `apt`, so it is intended for Debian/Ubuntu-based systems.
- Do not put real credentials in scripts, shell startup files, Git history, or logs.

## Known exercise assumptions

- Node.js exercises expect the downloaded application under `$HOME/node-app/package`
  and the app to listen on port `3000`.
- `node_app_status.sh` checks HTTP responsiveness and then inspects the Windows
  listening process. On a native Linux system, replace the Windows-specific process
  commands with Linux tooling such as `ss` and `ps`.
- `start_node_app.sh` uses `find -printf`, which is supported by GNU findutils.
- `install_java.sh` installs the distribution's `default-jdk`; the exact version
  depends on the configured package repositories.

## Duplicate cleanup

The two user-process sorting scripts had overlapping functionality. The repository
keeps the more complete version, `sorted_user_processes.sh`, which supports CPU or
memory sorting and a result limit. The earlier unlimited variant is not retained.

The `scripts/original/` copy of the fundamentals exercises has also been removed.
The numbered scripts in `scripts/fundamentals/` are the maintained learning versions.
