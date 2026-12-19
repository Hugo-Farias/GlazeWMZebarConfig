$Name = 'Wi-Fi'

Set-NetAdapterAdvancedProperty -Name $Name -AllProperties -RegistryKeyword "SoftwareRadioOff" -RegistryValue "1"
Disable-NetAdapter -Name $Name -Confirm:$false
# Start-Sleep -Seconds 5
Enable-NetAdapter -Name $Name -Confirm:$false
Set-NetAdapterAdvancedProperty -Name $Name -AllProperties -RegistryKeyword "SoftwareRadioOff" -RegistryValue "0"
