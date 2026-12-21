$Host.UI.RawUI.WindowTitle = "Restart Wifi"
$Name = 'Wi-Fi'

Write-Output Restarting Wifi...

netsh wlan disconnect
[Console]::Beep(800, 200)
Start-Sleep -Seconds 5
[Console]::Beep(800, 200)
Disable-NetAdapter -Name $Name -Confirm:$false
[Console]::Beep(800, 200)
Set-NetAdapterAdvancedProperty -Name $Name -AllProperties -RegistryKeyword "SoftwareRadioOff" -RegistryValue "1"
[Console]::Beep(800, 200)
Set-NetAdapterAdvancedProperty -Name $Name -AllProperties -RegistryKeyword "SoftwareRadioOff" -RegistryValue "0"
[Console]::Beep(800, 200)
Enable-NetAdapter -Name $Name -Confirm:$false
[Console]::Beep(1200, 200)
