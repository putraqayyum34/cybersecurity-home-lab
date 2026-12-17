# Troubleshooting log: Stage 1

Real problems I hit while building the lab, and how I solved them.

| Problem | Cause | Fix | Lesson |
|---|---|---|---|
| No "Add" button in VirtualBox | Renamed in 7.2 | Machine > Open... (Ctrl+A) | Older tutorials may not match the current version; check the actual menus |
| Only Adapter 1 visible in VM settings | Basic mode hides advanced options | Switch Settings to Expert mode | Advanced options are often hidden by default |
| Could not log in to an old Kali VM | Credentials from an earlier install were forgotten | Imported fresh Kali 2026.3 and deleted the old VM | Store credentials in a password manager |
| Kali disk nearly attached to the Metasploitable VM | Wizard pre-selected the last-used disk | Re-selected `Metasploitable.vmdk` via Add | Check every setting before clicking Finish |
| Metasploitable got NAT by default | VirtualBox gives every new VM NAT | Switched to internal network `lab-targets` | Defaults are not secure; verify them |
| `ping -c 8.8.8.8` printed usage text | Missing count value after `-c` | `ping -c 3 8.8.8.8` | Read error messages; they usually contain the hint |
| Test ran on the wrong machine | Typed into the Metasploitable console | Re-ran in the Kali terminal | Always check the prompt (`kali@kali` vs `msfadmin@metasploitable`) |
| `nmap -sv` gave "Scantype v not supported" | Linux options are case-sensitive | Used `-sV` | Case matters on Linux |
