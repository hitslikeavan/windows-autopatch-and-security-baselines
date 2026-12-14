#requires -Version 5.1
# Native Windows, local device only. Export a small allow-list of settings.
[CmdletBinding()]
param()
$ErrorActionPreference='Stop'
if (![Environment]::Is64BitProcess -or $env:OS -ne 'Windows_NT') { throw 'Use 64-bit Windows PowerShell.' }
$legacy='HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate'
$mdm='HKLM:\SOFTWARE\Microsoft\PolicyManager\current\device\Update'
function Read-PolicyValue([string]$Path,[string]$Property) {
    if (!(Test-Path -LiteralPath $Path)) { return 'Unset' }
    $key=Get-Item -LiteralPath $Path
    if ($key.GetValueNames() -notcontains $Property) { return 'Unset' }
    return $key.GetValue($Property)
}
$os=Get-ItemProperty -LiteralPath 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion'
[pscustomobject]@{
    Build="$($os.CurrentBuildNumber).$($os.UBR)"
    LegacyNoAuto=Read-PolicyValue "$legacy\AU" 'NoAutoUpdate'
    LegacyBlockUI=Read-PolicyValue $legacy 'SetDisableUXWUAccess'
    MdmMode=Read-PolicyValue $mdm 'AllowAutoUpdate'
    MdmBlockUI=Read-PolicyValue $mdm 'SetDisableUXWUAccess'
    UpdateService=[string](Get-Service -Name wuauserv).Status
    TransferService=[string](Get-Service -Name BITS).Status
}
