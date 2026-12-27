# Linux System Administration and Process Management Toolkit

A menu-driven C++ application for practicing Linux system administration and core Operating Systems concepts. This toolkit combines system monitoring, process management, file operations, permissions, and process-control demonstrations in one terminal-based application.

## Features

1. **System Information and Monitoring** — Displays the current user, kernel and OS information, CPU model, memory usage, disk usage, and system uptime.
2. **Process Monitoring and Management** — Lists running processes, searches for processes by name, and sends `SIGTERM` signals to selected process IDs (PIDs).
3. **File and Directory Management** — Creates files and directories, copies, renames, deletes, lists directory entries, and displays file metadata.
4. **Process Creation with `fork()`** — Creates child processes and demonstrates parent-child relationships and process synchronization.
5. **Process Execution with `exec()`** — Demonstrates replacing a child process image using `execlp()`.
6. **Process Termination and Synchronization** — Demonstrates process exit statuses, `waitpid()`, orphan processes, and zombie processes.
7. **File Permissions Management** — Views and modifies file permissions using octal permission modes and `chmod()`.
8. **Advanced Demonstrations** — Includes a permission analyzer, execution log viewer, multiple-child process management, and an integrated student-file processing scenario.

## Technologies and Requirements

- **Programming Language:** C++
- **Standard:** C++17
- **Operating System:** Linux (Ubuntu or another Linux distribution)
- **Compiler:** GCC / G++
- **Build Tool:** GNU Make (optional)

The application also uses standard Linux utilities, including:

- `ps`
- `pgrep`
- `free`
- `df`
- `uptime`
- `grep`
- `ls`

This project uses Linux/POSIX system interfaces such as `fork()`, `waitpid()`, `kill()`, `chmod()`, and directory APIs. It is not designed to compile natively on standard Windows without a Linux environment such as WSL or a virtual machine.

## Installation and Build

### 1. Clone the Repository

```bash
git clone https://github.com/foxxy-hub/Linux-Administration-Toolkit.git
```

### 2. Navigate to the Project Directory

```bash
cd Linux-Administration-Toolkit
```

### 3. Compile the Application

Using Make:

```bash
make
```

Alternatively, compile directly using G++:

```bash
g++ -std=c++17 -Wall -Wextra -pedantic main.cpp -o toolkit
```

## Running the Application

After successful compilation, execute:

```bash
./toolkit
```

The application displays a main menu where users can select different modules and follow the on-screen instructions.

**Note:** Some operations create or modify files in the current working directory. It is recommended to run the toolkit in a separate practice directory to keep other files isolated.

## Project Structure

```text
Linux-Administration-Toolkit/
│
├── main.cpp
├── README.md
├── Makefile
├── .gitignore
│
├── StudentRecords/
│   ├── student.txt
│   └── backup/
│       └── student_backup.txt
│
└── screenshots/
    ├── 4.png
    ├── 5.png
    ├── 6.png
    ├── 7.png
    ├── 8.png
    ├── 9.png
    ├── 10.png
    ├── 11.png
    ├── 12.png
    ├── 13.png
    ├── 14.png
    ├── 15.png
    ├── 16.png
    ├── 17.png
    └── 18.png
```

The compiled executable (`toolkit`) and runtime logs are generated locally and are intentionally excluded from version control. The application creates `toolkit.log` when recording operations.

## Operating Systems Concepts Demonstrated

This project provides practical demonstrations of several fundamental Operating Systems concepts.

| Concept | Functions / System Calls |
|---|---|
| Process creation | `fork()`, `getpid()`, `getppid()` |
| Program execution | `execlp()` |
| Process synchronization | `wait()`, `waitpid()` |
| Process exit status | `WIFEXITED`, `WEXITSTATUS` |
| Process signaling | `kill()`, `SIGTERM` |
| File handling | `open()`, `read()`, `write()`, `close()` |
| File metadata | `stat()` |
| File and directory management | `mkdir()`, `rename()`, `unlink()` |
| Directory traversal | `opendir()`, `readdir()`, `closedir()` |
| File permissions | `chmod()` and octal permission bits |

## Screenshots

The `screenshots/` directory contains 15 screenshots documenting the toolkit's execution and functionality.

These screenshots provide visual evidence of the application's terminal interface and implemented features.

## Notes

- The orphan- and zombie-process demonstrations are short educational examples. Their displayed process IDs and timing can vary between systems.
- Process termination affects real processes. Only enter a PID you own and intend to stop.
- The sample `StudentRecords` files are demonstration data, not real student records.
- Screenshots of the toolkit are included in the `screenshots/` directory.
- This application is intended for educational and academic purposes.

## Academic Context

This project was developed as a university-level Operating Systems major assignment to demonstrate practical understanding of Linux system administration, process management, file handling, process synchronization, and fundamental Linux system calls.

**Course:** Operating Systems  
**Project Title:** Linux System Administration and Process Management Toolkit  
**Project Type:** Major Academic Assignment  
**Institution:** City University of Science and Information Technology, Peshawar

## Authoring and Acknowledgment

Developed as an academic project to apply theoretical Operating Systems concepts through practical C++ programming and Linux system-level operations.

**GitHub Repository:**  
https://github.com/foxxy-hub/Linux-Administration-Toolkit
