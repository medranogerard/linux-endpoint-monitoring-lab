bash
#!/bin/bash
# Linux Network & DNS Diagnostic Script
# Author: Gerard Medrano

echo "=========================================="
echo "   Linux Endpoint Network & DNS Check     "
echo "=========================================="

echo -e "\n[1] Interface & IP Status:"
ip -brief a

echo -e "\n[2] Default Gateway:"
ip route | grep default

echo -e "\n[3] Configured DNS Nameservers:"
grep nameserver /etc/resolv.conf

echo -e "\n[4] Testing External IP Connectivity (8.8.8.8):"
if ping -c 2 8.8.8.8 &> /dev/null; then
    echo "PASS: External IP reachable"
else
    echo "FAIL: No external route"
fi

echo -e "\n[5] Testing DNS Resolution (google.com):"
if ping -c 2 google.com &> /dev/null; then
    echo "PASS: DNS resolution working"
else
    echo "FAIL: Temporary failure in name resolution"
fi

echo -e "\n=========================================="
