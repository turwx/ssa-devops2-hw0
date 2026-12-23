
#!/bin/bash

echo "========================================"
echo "         SYSTEM INFORMATION"
echo "========================================"

echo
echo "1. Operating System Version"
echo "----------------------------------------"

cat /etc/os-release
echo "Kernel version: $(uname -r)"

echo
echo "2. Users with Bash Shell"
echo "----------------------------------------"

getent passwd | awk -F: '$7 ~ /\/bash$/ {
    printf "Username: %-20s UID: %-6s Shell: %s\n", $1, $3, $7
}'

echo
echo "3. Open TCP and UDP Ports"
echo "----------------------------------------"

ss -tulnp

echo
echo "========================================"
echo "         END OF SYSTEM REPORT"
echo "========================================"
