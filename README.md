# VM Resource Usage Monitor

A simple Bash script to monitor CPU, memory (RAM), and disk usage on a Linux-based virtual machine. The script prompts the user for custom threshold values, checks current resource usage, and prints alerts if usage exceeds the set thresholds.

## Features

- Checks CPU, memory, and disk usage
- Allows user-defined thresholds for alerts
- Outputs current usage status to the terminal

## Future Improvements

- Add email alerts when thresholds are breached
- Record logs to a specified file (e.g., `/var/log/vm_monitor.log`)
- Allow environment variable configuration for thresholds and email recipient

## How to Use

1. Clone the repository:
   ```bash
   git clone https://github.com/yourusername/vm-resource-monitor.git
   cd vm-resource-monitor
   ```

2. Make the script executable:
   ```bash
   chmod +x monitor.sh
   ```

3. Run the script:
   ```bash
   ./monitor.sh
   ```

4. Enter the desired CPU, Memory, and Disk threshold values when prompted.

## Example Output

```
Enter CPU usage threshold (%): 70
Enter Memory usage threshold (%): 80
Enter Disk usage threshold (%): 85

========== THRESHOLDS ==========
CPU: 70
DISK: 85
MEMORY: 80
========== THRESHOLDS ==========

=============== ALERT ===============
CPU usage OK: 22.3%
Disk usage OK: 50%
Memory usage is high: 82.1%
```

## Author

Toba Shoyele

## License

This project is open-source and available under the [MIT License](LICENSE).
