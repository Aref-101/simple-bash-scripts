# Simple Bash Scripts

A small collection of Bash scripts I wrote while practising shell scripting on Linux. I'm keeping them here as a place to collect these exercises and refer back to them later.

## Scripts

- **`file-dir-Ntouch.sh`** — asks for a number and creates that many numbered files in `/files`.
- **`file_checker.sh`** — repeatedly checks a user-provided path and reports whether it points to an existing file or directory.
- **`mult-table.sh`** — prints multiplication tables from 1 to 10.
- **`myfile-constant-checker.sh`** — waits until `/myfile` exists, checking once per second.
- **`user-check.sh`** — looks up a username in `/etc/passwd` and displays the account's home directory and login shell.

## Running the scripts

Run a script from its directory with Bash:

```bash
bash script-name.sh
```

Alternatively, make it executable and run it directly:

```bash
chmod +x script-name.sh
./script-name.sh
```

## Notes

These are small practice scripts, not polished utilities. Some use fixed paths such as `/files` or `/myfile`; `file-dir-Ntouch.sh` also requires root privileges to create and write to `/files`. Review a script before running it, and adapt its paths to suit your environment.
