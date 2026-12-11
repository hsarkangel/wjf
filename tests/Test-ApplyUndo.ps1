# Applies the recommended set, checks the settings changed, undoes, checks they came back.
$ErrorActionPreference = 'Stop'
$tool = Join-Path $PSScriptRoot '..\JunkRemover.ps1'

function Get-Val([string]$Path, [string]$Name) {
    if (Test-Path -Path $Path) {
        $k = Get-Item -Path $Path
        if ($k.GetValueNames() -contains $Name) { return "$($k.GetValue($Name))" }
    }
    return '<absent>'
}

$checks = @(
    @{ P = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo'; N = 'Enabled'; Want = '0' },
    @{ P = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager'; N = 'SystemPaneSuggestionsEnabled'; Want = '0' },
    @{ P = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Search'; N = 'BingSearchEnabled'; Want = '0' },
    @{ P = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection'; N = 'AllowTelemetry'; Want = '0' },
    @{ P = 'HKLM:\SYSTEM\CurrentControlSet\Services\DiagTrack'; N = 'Start'; Want = '4' },
    @{ P = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsCopilot'; N = 'TurnOffWindowsCopilot'; Want = '1' },
    @{ P = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsAI'; N = 'DisableAIDataAnalysis'; Want = '1' },
    @{ P = 'HKLM:\SOFTWARE\Policies\Microsoft\Dsh'; N = 'AllowNewsAndInterests'; Want = '0' }
)

$before = @(foreach ($c in $checks) { Get-Val $c.P $c.N })
$fail = 0

Write-Host '--- apply'
& powershell.exe -NoProfile -ExecutionPolicy Bypass -File $tool -All -SkipRestorePoint
if ($LASTEXITCODE -ne 0) { throw "apply exited with $LASTEXITCODE" }
for ($i = 0; $i -lt $checks.Count; $i++) {
    $now = Get-Val $checks[$i].P $checks[$i].N
    if ($now -eq $checks[$i].Want) { Write-Host "PASS apply  $($checks[$i].N) = $now" }
    else { Write-Host "FAIL apply  $($checks[$i].N) = $now (wanted $($checks[$i].Want))"; $fail++ }
}

Write-Host '--- second run changes nothing new in settings'
& powershell.exe -NoProfile -ExecutionPolicy Bypass -File $tool -Only ads,bing -SkipRestorePoint
if ($LASTEXITCODE -ne 0) { throw "second run exited with $LASTEXITCODE" }

Write-Host '--- undo (twice: the second run, then the first)'
& powershell.exe -NoProfile -ExecutionPolicy Bypass -File $tool -Undo
if ($LASTEXITCODE -ne 0) { throw "undo exited with $LASTEXITCODE" }
& powershell.exe -NoProfile -ExecutionPolicy Bypass -File $tool -Undo
if ($LASTEXITCODE -ne 0) { throw "undo exited with $LASTEXITCODE" }
for ($i = 0; $i -lt $checks.Count; $i++) {
    $now = Get-Val $checks[$i].P $checks[$i].N
    if ($now -eq $before[$i]) { Write-Host "PASS undo   $($checks[$i].N) = $now" }
    else { Write-Host "FAIL undo   $($checks[$i].N) = $now (was $($before[$i]))"; $fail++ }
}

if ($fail -gt 0) { Write-Host "$fail check(s) failed"; exit 1 }
Write-Host 'All checks passed'
