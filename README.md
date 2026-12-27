# Linux System Administration and Process Management Toolkit

A menu-driven C++ application for practicing Linux system administration and core Operating Systems concepts. The toolkit brings system monitoring, process management, file operations, permissions, and process-control demonstrations together in one terminal program.

## Features

1. **System information** — displays the current user, kernel/OS information, CPU model, memory and disk usage, and uptime.
2. **Process monitoring and management** — lists running processes, searches by process name, and sends `SIGTERM` to a selected PID.
3. **File and directory management** — creates files and directories, copies, renames, deletes, lists entries, and displays file metadata.
4. **Process creation with `fork()`** — creates child processes and waits for them to finish.
5. **Process execution with `exec()`** — demonstrates replacing a child process image using `execlp()`.
6. **Process termination and synchronization** — demonstrates exit statuses, `waitpid()`, orphan processes, and zombie processes.
7. **File permissions** — views and changes permissions using octal modes and `chmod()`.
8. **Advanced demonstrations** — includes a permission analyzer, execution log viewer, multiple-child management, and an integrated student-file processing scenario.

## Requirements

- Linux (Ubuntu or another Linux distribution)
- A C++ compiler such as `g++`
- `make` (optional; the project can also be compiled directly)
- Standard Linux utilities used by the program, including `ps`, `pgrep`, `free`, `df`, `uptime`, `grep`, and `ls`

> This program uses Linux/POSIX interfaces such as `fork()`, `waitpid()`, `kill()`, `chmod()`, and directory APIs. It is not intended to compile natively on standard Windows without a Linux environment such as WSL or a virtual machine.

## Build

Open a terminal in this project directory and run:

```bash
make
```

Or compile directly:

```bash
g++ -std=c++17 -Wall -Wextra -pedantic main.cpp -o toolkit
```

## Run

```bash
./toolkit
```

The program displays a main menu. Choose a numbered module and follow the prompts. Some operations create or modify files in the current working directory; run the toolkit from a separate practice directory if you want to keep your other files isolated.

## Project files

```text
Linux-Administration-Toolkit/
├── main.cpp                 # Application source code
├── README.md                # Project documentation
├── Makefile                 # Build shortcut
├── .gitignore               # Excludes generated files
└── StudentRecords/
    ├── student.txt          # Sample file used by the integration scenario
    └── backup/
        └── student_backup.txt
```

The executable (`toolkit`) and runtime logs are generated locally and are intentionally not committed. The application creates `toolkit.log` when it records operations.

## Operating Systems concepts demonstrated

- Process creation and parent/child relationships: `fork()`, `getpid()`, `getppid()`
- Program replacement: `execlp()`
- Process synchronization and status handling: `wait()`, `waitpid()`, `WIFEXITED`, `WEXITSTATUS`
- Process signals: `kill()` and `SIGTERM`
- File operations: `open()`, `read()`, `write()`, `stat()`, `mkdir()`, `rename()`, `unlink()`
- Directory traversal: `opendir()`, `readdir()`, `closedir()`
- Permissions: `chmod()` and octal permission bits

## Notes

- The orphan- and zombie-process demonstrations are short educational examples. Their displayed process IDs and timing can vary between systems.
- Process termination affects real processes. Only enter a PID you own and intend to stop.
- The sample `StudentRecords` files are demonstration data, not real student records.
- No screenshots are included in this repository yet. Add genuine terminal screenshots after capturing them from your Linux environment; do not use placeholder or fabricated output images.

## Authoring and academic context

Developed as an Operating Systems major project for academic learning and demonstration. The project report is not included in this public repository because the downloaded copy contains student identifiers and unfilled screenshot placeholders. A privacy-reviewed, completed version can be added separately if required.
