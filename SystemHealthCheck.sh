#!/usr/bin/bash

# Colors and Styles
RED='\e[31m'
GREEN='\e[32m'
YELLOW='\e[33m'
BLUE='\e[34m'
MAGENTA='\e[35m'
CYAN='\e[36m'
RESET='\e[0m'


echo -e "${MAGENTA}This Shit Developed By MOHSEN${RESET} \n\n\n"

# system data
echo -e " ${CYAN}Current System: ${RESET}"
uname -a


# check CPU usage
echo -e "\n ${CYAN}CPU Usage:${RESET}"
ps -eo pid,comm,%cpu --sort=-%cpu | head

CPU=$(top -bn2 | awk '/Cpu\(s\)/ {print 100 - $8}' | tail -1)
CPU_INT=${CPU%.*}

if (( CPU_INT > 80 )); then
  echo -e "${RED}High CPU Usage: ${CPU}%${RESET}"
elif (( CPU_INT > 50 )); then
  echo -e "${YELLOW}Medium CPU Usage: ${CPU}%${RESET}"
else
  echo -e "${GREEN}Low CPU Usage: ${CPU}%${RESET}"
fi

# check Memory usage
echo -e "\n ${CYAN}Memory Usage:${RESET}"
free -h

MEM=$(free | awk '/Mem:/ {printf "%.2f", ($2 - $7) / $2 * 100}')
MEM_INT=${MEM%.*}

if (( MEM_INT > 80 )); then
   echo -e "${RED}High Memory Usage: ${MEM}%${RESET}"
elif (( MEM_INT > 50 )); then
  echo -e "${YELLOW}Medium Memory Usage: ${MEM}%${RESET}"
else
  echo -e "${GREEN}Low Memory Usage: ${MEM}%${RESET}"
fi

# check Disk usage
echo -e "\n ${CYAN}Disk Usage:${RESET}"
df -h

DISK=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

if (( DISK > 80 )); then
   echo -e "${RED}High Disk Usage: ${DISK}%${RESET}"
elif (( DISK > 50 )); then
  echo -e "${YELLOW}Medium Disk Usage: ${DISK}%${RESET}"
else
  echo -e "${GREEN}Low Disk Usage: ${DISK}%${RESET}"
fi

# Check Uptime
UPTIME_SEC=$(cut -d. -f1 /proc/uptime)

DAYS=$((UPTIME_SEC/86400))
HOURS=$(( (UPTIME_SEC%86400)/3600 ))
MINS=$(( (UPTIME_SEC%3600)/60 ))

echo -e "\n ${CYAN}Uptime: ${RESET} ${DAYS}d ${HOURS}h ${MINS}m"

# Save as .log

read -rp "Do you want to save the output as .log? (y/n): " ANSWER

case "$ANSWER" in
 (y|Y|yes|YES)
    LOG_FILE="health.log"
    echo -e "${BLUE}Saving output to $LOG_FILE ${RESET}"

    {
      echo -e "${BLUE}===== SYSTEM STATUS =====${RESET}"
      echo -e "${CYAN}Date:${RESET} $(date)"
      echo -e "${CYAN}Uptime:${RESET} $(uptime -p)"
      echo -e "${CYAN}Disk Usage:${RESET}"
      df -h /
      echo -e "${CYAN}Memory Usage:${RESET}"
      free -h
      echo -e "${CYAN}CPU Load:${RESET}"
      top

      echo -e "\n\n${MAGENTA}This Shit Developed By MOHSEN${RESET}"
    } >> "$LOG_FILE"

    echo -e "${GREEN}Output saved to $LOG_FILE${RESET}"
    ;;

  (n|N|no|NO)
    echo -e "\n\n${MAGENTA}This Shit Developed By MOHSEN${RESET}"
    exit 0
    ;;

  (*)
    echo -e "You should enter ${GREEN}y${RESET} or ${RED}n${RESET}."
    echo -e "\n\n${MAGENTA}This Shit Developed By MOHSEN${RESET}"
    exit 1
    ;;
esac