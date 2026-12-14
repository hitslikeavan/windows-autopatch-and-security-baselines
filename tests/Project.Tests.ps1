Describe 'Policy comparison' {
    It 'flags opposed UI values' {
        $r=& "$PSScriptRoot/../scripts/Get-PolicyFindings.ps1"
        if ($r[0].Finding -ne 'Compare scope') { throw 'Conflict missed' }
    }
    It 'does not pick a winning policy based on equal settings' {
        $r=& "$PSScriptRoot/../scripts/Get-PolicyFindings.ps1"
        if (@($r | Where-Object Finding -eq 'Values match').Count -ne 2) { throw 'Bad comparison' }
    }
    It 'holds an unverified CSP for review' {
        $r=& "$PSScriptRoot/../scripts/Get-PolicyFindings.ps1"
        if ($r[5].Finding -ne 'Need evidence') { throw 'Unsupported result' }
    }
    It 'rejects missing ownership' {
        $file=Join-Path (Get-Item TestDrive:\).FullName 'incomplete.csv'
        @('Setting,AuthorityA,ValueA,AuthorityB,ValueB','Updates,,1,MDM,1') | Set-Content -LiteralPath $file
        $failed=$false
        try { & "$PSScriptRoot/../scripts/Get-PolicyFindings.ps1" -Path $file } catch { $failed=$true }
        if (!$failed) { throw 'Unattributed evidence' }
    }
}
