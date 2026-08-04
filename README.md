# System Monitoring Script

## Project Overview

This is a Bash Shell Script developed as a DevOps Capstone Project. It monitors important Linux system resources and displays alerts when resource usage crosses predefined thresholds.

## Features

- Monitor Disk Usage
- Monitor CPU Usage
- Monitor Memory Usage
- Display Top 5 CPU Consuming Processes
- Display Top 5 Memory Consuming Processes
- Generate Warning Alerts
- Save Reports to Log File

## Requirements

- Linux (Ubuntu)
- Bash Shell

## Usage

```bash
chmod +x system_monitor.sh
./system_monitor.sh
```

## Thresholds

- CPU > 80%
- Memory > 80%
- Disk > 80%

## Log File

```
logs/monitor.log
```

## Commands Used

- df
- free
- top
- ps
- awk
- sed
- date
- hostname

## Author

Sumit
