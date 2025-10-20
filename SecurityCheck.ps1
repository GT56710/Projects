# SecurityCheck.ps1 
# open tcp ports 
Write-Output "n=== Open TCP Ports ===" 
Get-NetTCPConnection -State Listen | Select-Object -Property LocalAddress,LocalPort,OwningProcess | Sort-Object LocalPort | Format-Table -AutoSize 

Write-Output "n=== Firewall Profiles Status ===" 
Get-NetFirewallProfile | Select-Object Name, Enabled 

#list installed software 
Write-Output "'n=== Installed Software ==='" $registryPaths =@( "HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*" "HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*"
) 

foreach ($path in $registryPaths) { 
Get-ItemProperty $path | Select-Object DisplayName, DisplayVersion, Publisher | Where-Object { $_.DisplayName } 
}

Read-host "Press enter to exit..."