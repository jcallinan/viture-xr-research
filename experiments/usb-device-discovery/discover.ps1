$ErrorActionPreference = 'Stop'
$devices = Get-PnpDevice -PresentOnly | Select-Object Class,FriendlyName,Status
$devices | Format-Table -AutoSize
$devices | Export-Csv -Path (Join-Path $PSScriptRoot 'devices.csv') -NoTypeInformation
Write-Host 'Compare results before and after connecting glasses. Review CSV before publishing.'
