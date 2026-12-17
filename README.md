# Cybersecurity Home Lab

A hands-on home lab I am building to learn cybersecurity from the ground up, aligned with the **CompTIA Security+ (SY0-701)** exam objectives. Each stage adds new machines, new skills and a written lab report.

All attacks in this repo are performed **only against machines I own, inside an isolated virtual network**. The goal is defensive learning: understand how systems are attacked so I can secure and monitor them.

## Progress

| Stage | Focus | Status |
|---|---|---|
| [01 - Foundations](01-foundations/) | Build an isolated lab, reconnaissance with Nmap, first look at a vulnerable target | Lab built and tested (Dec 2026). Exercises in progress |
| [02 - Detection lab](02-detection-lab/) | Active Directory, firewall segmentation, Wazuh SIEM, vulnerability scanning | Planned |
| [03 - Purple team](03-purple-team/) | Attack chain mapped to MITRE ATT&CK, incident response, forensics, GRC | Planned |
| [scripts](scripts/) | Lab setup and automation scripts | Started |

## Current lab (Stage 1)

```mermaid
flowchart LR
    Internet((Internet))
    subgraph Host["Host laptop: Windows 11, VirtualBox 7.2"]
        Kali["Kali Linux 2026.3<br/>attacker<br/>eth0: NAT<br/>eth1: 10.10.20.11"]
        subgraph Lab["Internal network: lab-targets 10.10.20.0/24<br/>(no internet access)"]
            DHCP["VirtualBox DHCP<br/>10.10.20.2"]
            MS2["Metasploitable 2<br/>target<br/>10.10.20.12"]
        end
    end
    Internet <-- "NAT (updates only)" --> Kali
    Kali -- "internal network" --> MS2
```

| Component | Details |
|---|---|
| Host | Laptop, AMD Ryzen 5 4500U, 8 GB RAM, Windows 11 |
| Hypervisor | Oracle VirtualBox 7.2 |
| Attacker | Kali Linux 2026.3 (2 GB RAM, 2 vCPU), NAT + internal network adapters |
| Target | Metasploitable 2 (512 MB RAM, 1 vCPU), internal network only |
| Network | VirtualBox internal network `lab-targets`, 10.10.20.0/24, DHCP pool .10 to .50 |

## Skills practised so far

- Virtualization: building and configuring VMs, network adapters, snapshots
- Network design: isolating a vulnerable host on an internal network with no route to the internet
- Hardening basics: changing default credentials, disabling shared clipboard and drag-and-drop, patching
- Reconnaissance: host discovery (`nmap -sn`) and service/version detection (`nmap -sV`)
- Linux command line: `ip a`, `ifconfig`, `ping`, `apt`, `passwd`
- Troubleshooting and documenting issues

## Safety and ethics

- Every target in this lab is a VM I created. Scanning or attacking systems without permission is illegal (in Malaysia, under the Computer Crimes Act 1997).
- Vulnerable VMs are never connected to NAT, bridged or host-only networks.
- Snapshots are taken before each exercise so any change can be rolled back.
- No real passwords, personal data or public IPs are published in this repo.

## Roadmap

1. **Foundations:** lab build, Nmap, Wireshark, cryptography basics
2. **Detection lab:** pfSense segmentation, Windows Active Directory, Wazuh SIEM with Sysmon, OpenVAS scanning and remediation
3. **Purple team:** full attack chain against my own AD lab, incident response and forensics, automation scripts, risk register and policy
