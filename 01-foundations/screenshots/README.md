# Screenshots: Stage 1

Windows usernames are blurred and the Windows taskbar is cropped out. No passwords are shown.

| File | Shows |
|---|---|
| [01-downloads.png](01-downloads.png) | Kali Linux 2026.3 and Metasploitable 2 images downloaded |
| [02-dhcp-server.png](02-dhcp-server.png) | `VBoxManage dhcpserver add` and `list dhcpservers`: `lab-targets` enabled, pool 10.10.20.10 to .50 |
| [03-kali-adapters.png](03-kali-adapters.png) | Kali VM: 2 GB RAM, 2 CPUs, Adapter 1 NAT, Adapter 2 internal network `lab-targets` |
| [04-kali-password-changed.png](04-kali-password-changed.png) | Default Kali password changed with `passwd` |
| [05-kali-ip.png](05-kali-ip.png) | `ip a`: eth0 10.0.2.15 (NAT), eth1 10.10.20.11 (lab) |
| [06-snapshot.png](06-snapshot.png) | "kali updated" snapshot after full upgrade |
| [07-ms2-network.png](07-ms2-network.png) | Metasploitable 2 attached to internal network `lab-targets` only |
| [08-isolation-test.png](08-isolation-test.png) | Metasploitable gets 10.10.20.12; `ping 8.8.8.8` fails with "Network is unreachable" |
| [09-ping-and-discovery.png](09-ping-and-discovery.png) | Ping from Kali (0% loss) and `nmap -sn` finding 3 hosts |
| [10-nmap-sv.png](10-nmap-sv.png) | `nmap -sV` service scan: 23 open TCP ports |
| [11-dvwa-security-low.png](11-dvwa-security-low.png) | DVWA reached from Kali, security level set to low |
