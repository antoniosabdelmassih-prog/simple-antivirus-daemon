# Simple Antivirus Daemon

A basic antivirus monitoring tool developed using **Bash scripting on Ubuntu Linux** as an Operating Systems project.

The program monitors a specified directory, detects potentially malicious files based on their extensions or content, and moves suspicious files to a quarantine directory.

It also includes a restoration utility that allows users to review quarantined files and choose whether to restore, permanently delete, or skip them.

## Features

- **Directory Monitoring:** Periodically monitors a specified directory for changes.
- **Suspicious File Detection:** Identifies files based on predefined extensions and keywords.
- **File Quarantine:** Moves detected files to a dedicated quarantine directory.
- **File Restoration:** Allows users to restore quarantined files.
- **File Management:** Supports restoring, permanently deleting, or skipping quarantined files.
- **SHA-256 Whitelist:** Prevents previously restored files from being detected again by checking their filenames and SHA-256 hashes.
- **Persistent Whitelist:** Keeps trusted file information across program restarts.

## Project Structure

```text
simple-antivirus-daemon/
├── antivirusd.sh
├── restore.sh
├── Makefile
├── README.md
├── files/
├── malicious/
├── directory-info.last
├── directory-info.new
└── whitelist.txt
```

**Note:** The `files/` and `malicious/` directories are used for monitored and quarantined files. The directory information files and whitelist are generated or updated during execution.

## Technologies Used

- Bash Scripting
- Ubuntu Linux
- GNU Make
- SHA-256
- Linux Command-Line Utilities (`grep`, `cp`, `rm`, `ls`, `cmp`)

## Requirements

- Ubuntu Linux
- Bash
- Make
- Standard Linux command-line utilities

To install Make on Ubuntu:

```bash
sudo apt update
sudo apt install make
```

## How to Run

Open a terminal inside the project directory.

### 1. Run the Antivirus

Using Make:

```bash
make
```

Alternatively, run the script directly:

```bash
bash antivirusd.sh files malicious 5
```

Arguments:

- `files`: Directory to be monitored.
- `malicious`: Directory used for quarantined files.
- `5`: Monitoring interval in seconds.

The program scans the directory when it starts and checks for changes every 5 seconds.

Press `Ctrl + C` to stop the monitoring process.

### 2. Restore Quarantined Files

Stop the antivirus process before running the restoration utility.

Using Make:

```bash
make restore
```

Alternatively:

```bash
bash restore.sh files malicious
```

The program displays the quarantined files and allows the user to choose one of the following actions:

1. Restore the selected file.
2. Permanently delete the selected file.
3. Skip the file and return to the list.

## Detection Mechanism

The detection rules are implemented inside the `scan_files` function in `antivirusd.sh`.

**Suspicious file extensions:**

- `.exe`
- `.bat`
- `.vbs`
- `.scr`
- `.ps1`

**Suspicious keywords:**

- `virus`
- `trojan`
- `malware`
- `worm`
- `ransomware`

The program uses `grep` to search file contents for these keywords without case sensitivity.

A file is marked as suspicious if it matches at least one of the configured extensions or keywords.

## Directory Monitoring Mechanism

The program uses `ls -l` to collect information about the monitored directory.

It stores directory information in two files:

- `directory-info.last`: Previous directory information.
- `directory-info.new`: Updated directory information.

The two files are compared using `cmp`. If a change is detected, the directory is scanned again.

## Whitelist – Bonus Feature

The project includes a whitelist mechanism to prevent restored files from being detected repeatedly.

When a file is restored, its filename and SHA-256 hash are saved in `whitelist.txt`.

During subsequent scans, the antivirus checks both the filename and hash against the whitelist. If both match, the file is skipped.

The whitelist is stored in a text file, allowing trusted file information to persist even after the antivirus is stopped and restarted.

## Notes and Limitations

- The program is designed for directories containing files only; nested subdirectories are not supported.
- The antivirus and restoration scripts should not run simultaneously.
- Detection relies on predefined file extensions and keywords, rather than advanced malware analysis.
- This is an educational project demonstrating Bash scripting and Linux file-management concepts, not a replacement for professional antivirus software.

## Author

**Antonios Abdelmassih**

[GitHub Profile](https://github.com/antoniosabdelmassih-prog)
