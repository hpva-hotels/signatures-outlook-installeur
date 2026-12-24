# Désinstallation de Signatures Outlook.
# Les signatures déjà installées dans Outlook (%APPDATA%\Microsoft\Signatures) sont conservées.
$dest = Join-Path $env:LOCALAPPDATA 'Programs\SignaturesOutlook'

Get-Process SignaturesOutlook -ErrorAction SilentlyContinue | Stop-Process -Force
schtasks.exe /Delete /F /TN 'SignaturesOutlook-Campagnes' 2>$null | Out-Null
foreach ($folder in [Environment]::GetFolderPath('Programs'), [Environment]::GetFolderPath('Desktop')) {
    Remove-Item (Join-Path $folder 'Signatures Outlook.lnk') -ErrorAction SilentlyContinue
}
Remove-Item 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\SignaturesOutlook' -Recurse -ErrorAction SilentlyContinue
Remove-ItemProperty 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Run' -Name SignaturesOutlook -ErrorAction SilentlyContinue
Remove-Item $dest -Recurse -Force -ErrorAction SilentlyContinue
Write-Host 'Signatures Outlook a été désinstallé (les signatures Outlook existantes sont conservées).'
