# Linux Endpoint Networking & Troubleshooting Lab

Hands-on Ubuntu Server lab documenting core Linux network diagnostics, root cause analysis (RCA), and shell scripting for endpoint troubleshooting.

## Lab Environment
* **OS:** Ubuntu Linux (`ubuntutestlab`)
* **Virtualization:** VMware Workstation
* **Focus Areas:** Network interface diagnostics, DNS resolution troubleshooting, and automated health checks

---

## Case Study 1: Diagnosing "Temporary failure in name resolution"

### 1. Symptom
Running a `ping` test returned the following error:
```text
ping: a: Temporary failure in name resolution
```

### 2. Diagnostic Step (`ip a`)
Ran `ip a` to inspect active network interfaces, link states, and IP address assignments:
* **`lo` (Loopback):** `127.0.0.1/8` — Confirms the local TCP/IP stack is functioning.
* **`ens33` (Primary Ethernet Adapter):** `state UP` with DHCP IPv4 `192.168.145.128/24` — Confirms the VM has a valid local IP and active link.

<img width="802" height="252" alt="image" src="https://github.com" />

### 3. Root Cause & Resolution Steps
1. **Verify Gateway & External Routing:** Run `ping -c 4 8.8.8.8` to confirm internet reachability without DNS.
2. **Inspect DNS Configuration:** Check `/etc/resolv.conf` or `resolvectl status` to verify configured nameservers.
3. **Remediate:** Update DNS nameservers (e.g., `8.8.8.8` or local gateway) and re-test name resolution.
<img width="802" height="252" alt="image" src="https://github.com/user-attachments/assets/73272e41-148f-4169-9097-064d6c03007e" />

   ---

## Case Study 2: Disk Space Allocation & Filesystem Usage Analysis

### 1. Scenario
Simulating disk space consumption to test storage capacity monitoring and verify available space across mounted filesystems.

### 2. Diagnostic & Testing Steps (`fallocate` & `df -h`)
1. **Simulate Storage Load:** Executed `fallocate -l 500M testfile` to instantly allocate a 500MB dummy file for testing disk usage.
2. **Inspect Filesystem Usage:** Ran `df -h` to check human-readable disk space across all mounted filesystems:
   * **`/dev/mapper/ubuntu--vg-ubuntu--lv` (`/`):** `24G` total (`6.3G` used, `16G` available, `29%` usage) — Confirms sufficient root partition capacity.
   * **`/dev/sda2` (`/boot`):** `2.0G` total (`194M` used, `1.7G` available, `11%` usage) — Confirms healthy boot partition space.

<img width="709" height="166" alt="image" src="https://github.com/user-attachments/assets/7e87ec79-8d65-4dd8-9ca7-36cd969298da" />


### 3. Key Takeaways & Cleanup
* **Monitoring:** Using `df -h` quickly identifies full partitions (`100%` usage) that can cause application crashes or failed writes.
* **Cleanup:** Remove the test allocation using `rm testfile` and re-run `df -h` to verify reclaimed disk space.
Use code with caution.
Would you like me to:
• Add a Case Study 3 for an automated Bash health check script
• Help you extract the exact <img> URL from Issue #2 if you share its raw Markdown

## Case Study 3: SSH Service Troubleshooting & Remote Access Restoration

### 1. Symptom
Remote SSH connections to the Ubuntu endpoint were failing, and the SSH service was not responding.

### 2. Diagnostic Step (`systemctl`)
1. **Check Service Status:** Ran `sudo systemctl status ssh` and confirmed the service state was **`inactive (dead)`**.
2. **Privilege Escalation:** Resolved initial `sudo` authentication failures before executing administrative service controls.

### 3. Resolution & Verification Steps
1. **Start SSH Service:** Executed `sudo systemctl start ssh` to bring the daemon online immediately.
2. **Enable on Boot:** Executed `sudo systemctl enable ssh` to ensure the SSH service starts automatically after system reboots.
3. **Verify Status:** Re-ran `sudo systemctl status ssh` to confirm the service transitioned to **`active (running)`** and is ready for remote connections.
Use code with caution.
Would you like me to:
• Add a Case Study 4 covering your automated health check shell script
• Write a Bash troubleshooting script that checks DNS, disk space, and SSH status automatically


