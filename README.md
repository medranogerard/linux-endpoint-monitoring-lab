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
ping: 8: Temporary failure in name resolution
```

### 2. Diagnostic Step (`ip a`)
Ran `ip a` to inspect active network interfaces, link states, and IP address assignments:
* **`lo` (Loopback):** `127.0.0.1/8` — Confirms the local TCP/IP stack is functioning.
* **`ens33` (Primary Ethernet Adapter):** `state UP` with DHCP IPv4 `192.168.145.128/24` — Confirms the VM has a valid local IP and active link.

*(Paste your image link from Issue #3 here)*

### 3. Root Cause & Resolution Steps
1. **Verify Gateway & External Routing:** Run `ping -c 4 8.8.8.8` to confirm internet reachability without DNS.
2. **Inspect DNS Configuration:** Check `/etc/resolv.conf` or `resolvectl status` to verify configured nameservers.
3. **Remediate:** Update DNS nameservers (e.g., `8.8.8.8` or local gateway) and re-test name resolution.

Preview
Linux Endpoint Networking & Troubleshooting Lab
Hands-on Ubuntu Server lab documenting core Linux network diagnostics, root cause analysis (RCA), and shell scripting for endpoint troubleshooting.

Lab Environment
OS: Ubuntu Linux (ubuntutestlab)
Virtualization: VMware Workstation
Focus Areas: Network interface diagnostics, DNS resolution troubleshooting, and automated health checks
Case Study 1: Diagnosing "Temporary failure in name resolution"
1. Symptom
Running a ping test returned the following error:

ping: 8: Temporary failure in name resolution
2. Diagnostic Step (ip a)
Ran ip a to inspect active network interfaces, link states, and IP address assignments:

lo (Loopback): 127.0.0.1/8 — Confirms the local TCP/IP stack is functioning.
ens33 (Primary Ethernet Adapter): state UP with DHCP IPv4 192.168.145.128/24 — Confirms the VM has a valid local IP and active link.
(Paste your image link from Issue #3 here)

3. Root Cause & Resolution Steps
Verify Gateway & External Routing: Run ping -c 4 8.8.8.8 to confirm internet reachability without DNS.
Inspect DNS Configuration: Check /etc/resolv.conf or resolvectl status to verify configured nameservers.
Remediate: Update DNS nameservers (e.g., 8.8.8.8 or local gateway) and re-test name resolution.<img width="802" height="252" alt="image" src="https://github.com/user-attachments/assets/2cdbba9f-dcec-4846-8172-4cd1ff825423" />
