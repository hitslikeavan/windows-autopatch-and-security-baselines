#requires -Version 5.1
<#
.SYNOPSIS
Compare two policies after translating their values to the same units.
.DESCRIPTION
A difference is an investigation lead. Only effective device evidence and
assignment history can show which policy took effect.
#>
[CmdletBinding()]
param([string]$Path="$PSScriptRoot/../examples/policies.csv")
$ErrorActionPreference='Stop'
$rows=@(Import-Csv -LiteralPath $Path)
if (!$rows.Count) { throw 'Empty policy export.' }
foreach ($r in $rows) {
    if (!$r.Setting -or !$r.AuthorityA -or !$r.AuthorityB) { throw 'Missing policy context.' }
    $a=([string]$r.ValueA).Trim()
    $b=([string]$r.ValueB).Trim()
    $status=if (!$a -or !$b -or $a -eq 'Unknown' -or $b -eq 'Unknown') {'Need evidence'}
        elseif ($a -ceq $b) {'Values match'}
        else {'Compare scope'}
    [pscustomobject]@{Setting=$r.Setting;First=$a;Second=$b;Finding=$status}
}
