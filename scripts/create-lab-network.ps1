# Creates the isolated VirtualBox internal network "lab-targets" with its own DHCP server.
# Run in PowerShell on the Windows host (VirtualBox installed in the default location).
# VMs attached to this network can reach each other but have no route to the internet.

$vbox = "C:\Program Files\Oracle\VirtualBox\VBoxManage.exe"

& $vbox dhcpserver add `
    --network=lab-targets `
    --server-ip=10.10.20.2 `
    --netmask=255.255.255.0 `
    --lower-ip=10.10.20.10 `
    --upper-ip=10.10.20.50 `
    --enable

# Verify: lab-targets should show "Enabled: Yes"
& $vbox list dhcpservers
