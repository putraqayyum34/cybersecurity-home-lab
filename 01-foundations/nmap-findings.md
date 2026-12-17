# Nmap service scan: Metasploitable 2

**Target:** 10.10.20.12 (isolated lab VM)
**Command:** `nmap -sV 10.10.20.12 -oN ~/scan-metasploitable.txt`
**Result:** 23 open TCP ports in about 12 seconds (top 1,000 ports scanned)

This is a first-pass summary of the most notable services. A full risk table with severity and remediation is the next exercise.

| Port | Service / version | Why it matters |
|---|---|---|
| 21 | FTP, vsftpd 2.3.4 | This version was distributed with a backdoor in 2011 |
| 22 | SSH, OpenSSH 4.7p1 | 2008-era release; weak passwords can be brute-forced |
| 23 | Telnet | Sends usernames and passwords in plaintext |
| 80 | HTTP, Apache 2.2.8 | Hosts deliberately vulnerable web apps (DVWA, Mutillidae, phpMyAdmin) |
| 139, 445 | SMB, Samba 3.x | Old Samba versions with known remote code execution flaws |
| 1524 | Bind shell | An open root shell, no authentication |
| 2049 | NFS | File shares that can be mounted remotely |
| 3306, 5432 | MySQL, PostgreSQL | Databases exposed to the network |
| 5900 | VNC | Remote desktop with a weak password |
| 6667 | IRC, UnrealIRCd | Version known for a backdoored release |

**Lesson:** every open port is attack surface. Patching and turning off unneeded services (hardening) remove most of these risks.
