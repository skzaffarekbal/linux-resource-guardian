# Linux Resource Guardian

A lightweight Bash script that continuously monitors CPU and RAM usage on Linux systems. When system resources reach critical levels, it warns the user and automatically closes selected applications (such as Google Chrome and Visual Studio Code) to help prevent system freezes or crashes.

> **Note:** This project is intended for Linux systems only.

---

## Features

- 📊 Monitors CPU usage every 10 seconds.
- 🧠 Monitors RAM usage every 10 seconds.
- 🔔 Plays a warning sound when CPU or RAM usage reaches **93%**.
- 🚨 Automatically closes selected applications when CPU or RAM usage exceeds **98%**.
- ⚡ Lightweight with no external dependencies (except optional `beep` utility).
- 🐧 Works on most Linux distributions.

---

## How It Works

The script continuously checks:

- CPU usage
- RAM usage

### Warning Threshold

If either CPU or RAM usage is **93% or higher**, the script:

- Displays a warning message
- Plays a beep sound (or terminal bell if `beep` is unavailable)

### Critical Threshold

If either CPU or RAM usage exceeds **98%**, the script automatically closes:

- Google Chrome
- Visual Studio Code

This helps free up system resources and may prevent the system from becoming unresponsive.

---

## Requirements

- Linux
- Bash
- `grep`
- `awk`
- `pkill`

Optional:

- `beep` (for audible warning)

Install `beep` on Ubuntu/Debian:

```bash
sudo apt install beep
```

---

## Installation

Clone the repository:

```bash
git clone https://github.com/skzaffarekbal/linux-resource-guardian.git
```

Go to the project directory:

```bash
cd linux-resource-guardian
```

Make the script executable:

```bash
chmod +x resource_check.sh
```

Run it:

```bash
./resource_check.sh
```

---

## Customization

You can easily modify the script to suit your needs.

### Change Warning Threshold

```bash
93
```

Example:

```bash
if [ "$cpu_usage" -ge 93 ] || [ "$ram_usage" -ge 93 ]; then
```

---

### Change Critical Threshold

```bash
98
```

Example:

```bash
if [ "$cpu_usage" -gt 98 ] || [ "$ram_usage" -gt 98 ]; then
```

---

### Change Monitoring Interval

Current:

```bash
sleep 10
```

Change it to:

```bash
sleep 5
```

to check every 5 seconds.

---

### Change Applications to Close

Currently:

```bash
pkill -f chrome
pkill -f code
```

You can add or remove applications, for example:

```bash
pkill -f firefox
pkill -f slack
pkill -f discord
pkill -f teams
```

---

## Example Output

Normal:

```text
CPU usage: 42%, RAM usage: 51% - within limits.
```

Warning:

```text
Warning: CPU or RAM usage is above 93%.
CPU: 95%, RAM: 82%
```

Critical:

```text
CPU or RAM usage is greater than 98%.
Closing Chrome and VS Code.
```

---

## Limitations

- Linux only.
- CPU usage calculation is based on a single `/proc/stat` snapshot and may not represent instantaneous CPU utilization.
- Unsaved work may be lost if applications are forcefully closed.
- Currently supports only the applications specified in the script.

---

## Future Improvements

- More accurate CPU usage calculation.
- Configuration file for thresholds.
- Desktop notifications.
- Log file support.
- Whitelist/blacklist for applications.
- System tray support.
- Automatic startup on login.
- Support for additional Linux desktop environments.

---

## Contributing

Contributions, suggestions, and improvements are welcome.

If you find a bug or have an idea for a new feature, feel free to open an issue or submit a pull request.

---

## License

This project is licensed under the MIT License.

---

## Disclaimer

This script forcefully terminates applications when resource usage exceeds the configured threshold. Use it at your own risk, as unsaved work in affected applications may be lost.
