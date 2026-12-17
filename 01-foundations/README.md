# Stage 1: Foundations (Wave 1)

**Dates:** 16 to 17 December 2026
**Status:** Lab built and verified. Exercises (risk table, Wireshark, Metasploit) are next.

## Objective

Build a safe, isolated lab on an 8 GB laptop where an attacker VM can reach a deliberately vulnerable target, while the target has no way to reach the internet or my home network. Then confirm the lab works with basic reconnaissance.

## Architecture

| VM | Role | RAM / CPU | Adapters | IP |
|---|---|---|---|---|
| Kali Linux 2026.3 | Attacker | 2048 MB / 2 | Adapter 1: NAT (updates) <br> Adapter 2: Internal network `lab-targets` | eth0 10.0.2.15 (NAT) <br> eth1 10.10.20.11 |
| Metasploitable 2 | Vulnerable target | 512 MB / 1 | Adapter 1: Internal network `lab-targets` only | 10.10.20.12 |
| VirtualBox DHCP | Address assignment | n/a | `lab-targets` | 10.10.20.2 |

## Steps

### Day 1: Hypervisor, network and attacker VM

1. Installed **VirtualBox 7.2.24** and 7-Zip on the Windows 11 host.
2. Downloaded the official **Kali Linux 2026.3 VirtualBox image** (kali.org) and **Metasploitable 2** (Rapid7, via SourceForge).
3. Created the isolated **internal network `lab-targets`** with its own DHCP server (see [`scripts/create-lab-network.ps1`](../scripts/create-lab-network.ps1)):
   - Subnet 10.10.20.0/24, DHCP server 10.10.20.2, pool 10.10.20.10 to 10.10.20.50
4. Imported Kali and configured it:
   - Adapter 1 = NAT for updates, Adapter 2 = `lab-targets` for the lab
   - Shared clipboard and drag-and-drop **disabled** to reduce data leakage between VM and host
5. **Changed the default Kali password** on first login, then fully patched the system with `sudo apt update && sudo apt full-upgrade -y`.
6. Verified interfaces with `ip a` (eth1 received 10.10.20.11 from the lab DHCP server).
7. Took a **snapshot** of the clean, updated Kali VM.

![DHCP server for lab-targets](screenshots/02-dhcp-server.png)

![Kali network adapters](screenshots/03-kali-adapters.png)

![Kali ip a output](screenshots/05-kali-ip.png)

### Day 2: Target VM and isolation test

8. Created a new VM for Metasploitable 2 (Other Linux 32-bit, 512 MB RAM) and attached the existing `Metasploitable.vmdk` disk.
9. Changed its network from the VirtualBox default (NAT) to **internal network `lab-targets` only**, with adapters 2 to 4 disabled.
10. Confirmed it received **10.10.20.12** via DHCP.
11. **Isolation test:** from Metasploitable, `ping -c 3 8.8.8.8` returned `connect: Network is unreachable`. The vulnerable host has no route to the internet.

![Metasploitable on lab-targets only](screenshots/07-ms2-network.png)

![Isolation test](screenshots/08-isolation-test.png)

### Day 2: First tests from Kali

| Test | Command | Result |
|---|---|---|
| Connectivity | `ping -c 3 10.10.20.12` | 3 sent, 3 received, 0% loss |
| Host discovery | `nmap -sn 10.10.20.0/24` | 3 live hosts (.2 DHCP, .11 Kali, .12 Metasploitable) in 2.89 s |
| Service scan | `nmap -sV 10.10.20.12 -oN ~/scan-metasploitable.txt` | **23 open TCP ports** out of the top 1,000 |
| Web app | Browsed to `http://10.10.20.12` and logged in to DVWA | DVWA reachable; security level set to **low** for learning |

![Ping and host discovery](screenshots/09-ping-and-discovery.png)

![nmap -sV results](screenshots/10-nmap-sv.png)

![DVWA security level low](screenshots/11-dvwa-security-low.png)

Notable services found by `nmap -sV` (summary in [nmap-findings.md](nmap-findings.md)):

- **21/tcp** vsftpd 2.3.4 (version known for a backdoored release)
- **23/tcp** Telnet (credentials sent in plaintext)
- **139, 445/tcp** Samba 3.x
- **1524/tcp** bind shell (open root shell)
- **2049/tcp** NFS
- **3306, 5432/tcp** MySQL and PostgreSQL exposed to the network
- **6667/tcp** UnrealIRCd (version known for a backdoored release)

## Key takeaways

- Outdated software and unnecessary open services are the main reasons systems get compromised. A hardened server usually exposes only a few ports; this target exposes 23.
- Default settings are not secure: VirtualBox gives every new VM NAT access by default, which would have put a vulnerable host on the internet.
- Isolation must be **tested**, not assumed.

## Security+ SY0-701 mapping

| What I did | Concept | Objective |
|---|---|---|
| Isolated the target on an internal network with no internet | Segmentation, isolation | 3.1, 2.5 |
| Ran every system as a VM | Virtualization and its risks | 3.1 |
| Changed the default Kali password | Changing default credentials | 2.5 |
| Disabled shared clipboard and drag-and-drop | Reducing attack surface | 2.5 |
| Fully patched Kali | Patch management | 2.5, 4.3 |
| Snapshots before and after work | Backup and recovery | 3.4 |
| `nmap -sn` and `nmap -sV` | Active reconnaissance, vulnerability identification | 4.3, 5.5 |
| Identified Telnet and FTP as unencrypted | Insecure vs. secure protocols | 4.5 |
| Found 2008-era software with known backdoors | Software vulnerabilities, supply chain risk | 2.3 |

## Screenshots

All screenshots, with descriptions, are in [`screenshots/`](screenshots/).

## Troubleshooting log

See [troubleshooting.md](troubleshooting.md) for the problems I hit and how I fixed them.

## Next steps

- [ ] Snapshot both VMs as "Wave 1 clean"
- [ ] Exercise 1: turn the Nmap results into a risk table (port, service, risk, remediation)
- [ ] Exercise 2: capture a Telnet login with Wireshark and show the plaintext credentials
- [ ] Exercise 3: exploit vsftpd 2.3.4 with Metasploit, then document the fix
