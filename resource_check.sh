#!/bin/bash

# Function to get CPU usage percentage
get_cpu_usage() {
    # Read the CPU statistics
    cpu_line=$(grep 'cpu ' /proc/stat)
    
    # Parse the CPU statistics
    user=$(echo $cpu_line | awk '{print $2}')
    nice=$(echo $cpu_line | awk '{print $3}')
    system=$(echo $cpu_line | awk '{print $4}')
    idle=$(echo $cpu_line | awk '{print $5}')
    iowait=$(echo $cpu_line | awk '{print $6}')
    irq=$(echo $cpu_line | awk '{print $7}')
    softirq=$(echo $cpu_line | awk '{print $8}')
    steal=$(echo $cpu_line | awk '{print $9}')
    
    # Calculate total and idle times
    total=$((user + nice + system + idle + iowait + irq + softirq + steal))
    idle_all=$((idle + iowait))
    
    # Calculate busy time
    busy=$((total - idle_all))
    
    # Calculate CPU usage percentage
    cpu_usage=$((busy * 100 / total))
    
    echo $cpu_usage
}

# Function to get RAM usage percentage
get_ram_usage() {
    # Read memory statistics
    mem_total=$(grep MemTotal /proc/meminfo | awk '{print $2}')
    mem_available=$(grep MemAvailable /proc/meminfo | awk '{print $2}')
    
    # Calculate used memory
    mem_used=$((mem_total - mem_available))
    
    # Calculate RAM usage percentage
    ram_usage=$((mem_used * 100 / mem_total))
    
    echo $ram_usage
}

# Function to play a warning sound
play_warning_sound() {
    # Check if 'beep' is available and play sound
    if command -v beep &> /dev/null; then
        beep -f 1000 -l 500  # Play a 1kHz tone for 500ms
    else
        echo -e "\a"  # ASCII bell if 'beep' is not available
    fi
}

# Check CPU and RAM usage and close applications if threshold exceeded
while true; do
    cpu_usage=$(get_cpu_usage)
    ram_usage=$(get_ram_usage)
    
    # Warning sound if CPU or RAM usage is greater than or equal to 94%
    if [ "$cpu_usage" -ge 93 ] || [ "$ram_usage" -ge 93 ]; then
        echo "Warning: CPU or RAM usage is above 93%. CPU: $cpu_usage%, RAM: $ram_usage%"
        play_warning_sound  # Play warning sound
    fi
    
    # Check if CPU or RAM exceeds 98% and close applications
    if [ "$cpu_usage" -gt 98 ] || [ "$ram_usage" -gt 98 ]; then
        echo "CPU or RAM usage is greater than 98%. Closing VScode and Chrome."
        echo ""
        #pkill -f gnome-terminal  # Close GNOME Terminal
        #pkill -f konsole         # Close KDE Konsole
        #pkill -f xterm           # Close xterm
        #pkill -f skypeforlinux    # Close Skype for Linux
        pkill -f chrome           # Close Chrome
        pkill -f code             # Close vscode
    else
        echo "CPU usage: $cpu_usage%, RAM usage: $ram_usage% - within limits."
        echo ""
    fi
    
    sleep 10  # Check every 10 seconds
done

# chmod +x resource_check.sh
# ./resource_check.sh

