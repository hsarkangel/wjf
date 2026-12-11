<#
.SYNOPSIS
    WinJunkFix - removes preinstalled junk apps and turns off ads,
    tracking and AI extras in Windows 10 and 11. Every setting it changes is
    saved, so it can be undone.

.EXAMPLE
    .\WinJunkFix.ps1                    # menu: pick what to clean
    .\WinJunkFix.ps1 -All             # apply the recommended set, no questions
    .\WinJunkFix.ps1 -All -DryRun     # show what would change, change nothing
    .\WinJunkFix.ps1 -Undo            # put back the settings from the last run
    .\WinJunkFix.ps1 -Only ads,bing   # apply only these items
    .\WinJunkFix.ps1 -Preset Basic    # Basic, Recommended or Aggressive, no questions

    Quick start from any PowerShell window:
    irm hsarkangel.github.io/wjf | iex
#>
[CmdletBinding()]
param(
    [switch]$All,
    [switch]$DryRun,
    [switch]$Undo,
    [switch]$SkipRestorePoint,
    [string[]]$Only,
    [string]$Preset  # Basic, Recommended or Aggressive
)

$Script:Version = '1.1.2'
$Script:DataDir = Join-Path $env:ProgramData 'WinJunkFix'
$Script:OldDataDir = Join-Path $env:ProgramData 'WindowsJunkRemover'  # backups from before the rename
$Script:Backup  = New-Object System.Collections.ArrayList
$Script:Changes = 0
$Script:BoundParams = $PSBoundParameters
$Script:SourceUrl = 'https://hsarkangel.github.io/wjf/'

# ---------------------------------------------------------------- output

function Write-Banner {
    Write-Host ''
    Write-Host '  ==============================================' -ForegroundColor Cyan
    Write-Host "         WINJUNKFIX  v$Script:Version" -ForegroundColor Cyan
    Write-Host '     Clean, faster, quieter Windows' -ForegroundColor Cyan
    Write-Host '  ==============================================' -ForegroundColor Cyan
    if ($DryRun) { Write-Host '     DRY RUN: nothing will be changed' -ForegroundColor Yellow }
    Write-Host ''
}
function Write-Step([string]$Message) { Write-Host "  > $Message" -ForegroundColor Cyan }
function Write-Ok([string]$Message)   { Write-Host "    OK  $Message" -ForegroundColor Green }
function Write-Skip([string]$Message) { Write-Host "    --  $Message" -ForegroundColor DarkGray }
function Write-Note([string]$Message) { Write-Host "    !!  $Message" -ForegroundColor Yellow }

function Show-ThankYou {
    Write-Host ''
    Write-Host '  ==============================================' -ForegroundColor Magenta
    Write-Host '     Thanks for using WinJunkFix!' -ForegroundColor Magenta
    Write-Host '     Enjoy your cleaner, faster Windows.' -ForegroundColor Magenta
    Write-Host ''
    Write-Host '     Created by LG Informatica' -ForegroundColor Magenta
    Write-Host '  ==============================================' -ForegroundColor Magenta
    Write-Host ''
}

# ---------------------------------------------------------------- helpers

function Test-IsAdmin {
    $id = [Security.Principal.WindowsIdentity]::GetCurrent()
    $principal = New-Object Security.Principal.WindowsPrincipal $id
    return $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
}

function Set-RegValue {
    param(
        [Parameter(Mandatory)][string]$Path,
        [Parameter(Mandatory)][string]$Name,
        [Parameter(Mandatory)][object]$Value,
        [string]$Type = 'DWord'
    )
    $existed = $false
    $old = $null
    $oldType = $null
    if (Test-Path -Path $Path) {
        $key = Get-Item -Path $Path
        if ($key.GetValueNames() -contains $Name) {
            $existed = $true
            $old = $key.GetValue($Name, $null, 'DoNotExpandEnvironmentNames')
            $oldType = $key.GetValueKind($Name).ToString()
        }
    }
    if ($existed -and ("$old" -eq "$Value") -and ($oldType -eq $Type)) {
        Write-Skip "$Name already set"
        return
    }
    if ($DryRun) {
        Write-Ok "[dry run] would set $Path\$Name = $Value"
        $Script:Changes++
        return
    }
    [void]$Script:Backup.Add([pscustomobject]@{
        Kind = 'Registry'; Path = $Path; Name = $Name
        Existed = $existed; OldValue = $old; OldType = $oldType
    })
    try {
        if (-not (Test-Path -Path $Path)) { New-Item -Path $Path -Force -ErrorAction Stop | Out-Null }
        New-ItemProperty -Path $Path -Name $Name -Value $Value -PropertyType $Type -Force -ErrorAction Stop | Out-Null
    } catch {
        $Script:Backup.RemoveAt($Script:Backup.Count - 1)
        Write-Note "$Name skipped: Windows blocks this setting on this PC"
        return
    }
    Write-Ok "$Name = $Value"
    $Script:Changes++
}

function Remove-JunkApp {
    param([Parameter(Mandatory)][string]$Pattern)
    $installed = @(Get-AppxPackage -AllUsers -Name $Pattern -ErrorAction SilentlyContinue |
        Sort-Object -Property PackageFullName -Unique)
    $provisioned = @(Get-AppxProvisionedPackage -Online -ErrorAction SilentlyContinue |
        Where-Object { $_.DisplayName -like $Pattern })
    if ($installed.Count -eq 0 -and $provisioned.Count -eq 0) {
        Write-Skip "$Pattern not installed"
        return
    }
    foreach ($pkg in $installed) {
        if ($DryRun) { Write-Ok "[dry run] would remove $($pkg.Name)"; $Script:Changes++; continue }
        try {
            Remove-AppxPackage -Package $pkg.PackageFullName -AllUsers -ErrorAction Stop
            Write-Ok "removed $($pkg.Name)"
            $Script:Changes++
        } catch {
            Write-Note "could not remove $($pkg.Name): $($_.Exception.Message)"
        }
    }
    foreach ($pkg in $provisioned) {
        if ($DryRun) { Write-Ok "[dry run] would stop $($pkg.DisplayName) coming back for new users"; continue }
        try {
            Remove-AppxProvisionedPackage -Online -PackageName $pkg.PackageName -ErrorAction Stop | Out-Null
            Write-Ok "$($pkg.DisplayName) will not be installed for new users"
        } catch {
            Write-Note "could not unprovision $($pkg.DisplayName): $($_.Exception.Message)"
        }
    }
}

function Clear-TempFiles {
    $folders = @($env:TEMP, (Join-Path $env:WINDIR 'Temp')) | Select-Object -Unique
    foreach ($folder in $folders) {
        if (-not (Test-Path -Path $folder)) { continue }
        $files = @(Get-ChildItem -Path $folder -Recurse -File -Force -ErrorAction SilentlyContinue)
        $bytes = 0
        foreach ($f in $files) { $bytes += $f.Length }
        $mb = [math]::Round($bytes / 1MB, 1)
        if ($DryRun) { Write-Ok "[dry run] would clear about $mb MB in $folder"; $Script:Changes++; continue }
        Get-ChildItem -Path $folder -Force -ErrorAction SilentlyContinue |
            Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
        Write-Ok "cleared about $mb MB in $folder (files in use were skipped)"
        $Script:Changes++
    }
}

# ---------------------------------------------------------------- what it can do

$CDM = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager'

$JunkApps = @(
    'Microsoft.BingNews', 'Microsoft.BingWeather', 'Microsoft.BingSearch',
    'Microsoft.GetHelp', 'Microsoft.Getstarted', 'Microsoft.WindowsFeedbackHub',
    'Microsoft.MicrosoftSolitaireCollection', 'Microsoft.MicrosoftOfficeHub',
    'Microsoft.People', 'Microsoft.549981C3F5F10', 'Microsoft.Todos',
    'Microsoft.PowerAutomateDesktop', 'MicrosoftCorporationII.QuickAssist',
    'Clipchamp.Clipchamp', 'Microsoft.MixedReality.Portal', 'Microsoft.SkypeApp',
    'king.com.*', '*CandyCrush*', 'SpotifyAB.SpotifyMusic', 'Disney.*',
    '*TikTok*', '*Facebook*', '*Instagram*'
)

$XboxApps = @(
    'Microsoft.XboxApp', 'Microsoft.GamingApp', 'Microsoft.XboxGamingOverlay',
    'Microsoft.XboxGameOverlay', 'Microsoft.XboxIdentityProvider',
    'Microsoft.XboxSpeechToTextOverlay', 'Microsoft.Xbox.TCUI'
)

$Tweaks = @(
    @{ Id = 'ads'; Default = $true
       Title = 'Turn off ads and app suggestions'
       Note  = 'Start menu, Settings, lock screen and the "finish setting up" nag'
       Action = {
           foreach ($n in 'SubscribedContent-338388Enabled', 'SubscribedContent-338389Enabled',
                          'SubscribedContent-338393Enabled', 'SubscribedContent-353694Enabled',
                          'SubscribedContent-353696Enabled', 'SystemPaneSuggestionsEnabled',
                          'SilentInstalledAppsEnabled', 'RotatingLockScreenOverlayEnabled') {
               Set-RegValue -Path $CDM -Name $n -Value 0
           }
           Set-RegValue -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\UserProfileEngagement' -Name 'ScoobeSystemSettingEnabled' -Value 0
       } }
    @{ Id = 'adid'; Default = $true
       Title = 'Turn off the advertising ID'
       Note  = 'Apps stop getting an ID used to show you targeted ads'
       Action = {
           Set-RegValue -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo' -Name 'Enabled' -Value 0
           Set-RegValue -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Privacy' -Name 'TailoredExperiencesWithDiagnosticDataEnabled' -Value 0
       } }
    @{ Id = 'telemetry'; Default = $true
       Title = 'Send less data to Microsoft'
       Note  = 'Diagnostic data set to the minimum and its background service stopped'
       Action = {
           Set-RegValue -Path 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection' -Name 'AllowTelemetry' -Value 0
           Set-RegValue -Path 'HKLM:\SYSTEM\CurrentControlSet\Services\DiagTrack' -Name 'Start' -Value 4
           if (-not $DryRun) { Stop-Service -Name 'DiagTrack' -Force -ErrorAction SilentlyContinue }
       } }
    @{ Id = 'bing'; Default = $true
       Title = 'Remove Bing web results from Start search'
       Note  = 'Searching in Start finds your apps and files, not web pages'
       Action = {
           Set-RegValue -Path 'HKCU:\Software\Policies\Microsoft\Windows\Explorer' -Name 'DisableSearchBoxSuggestions' -Value 1
           Set-RegValue -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Search' -Name 'BingSearchEnabled' -Value 0
       } }
    @{ Id = 'copilot'; Default = $true
       Title = 'Turn off Copilot'
       Note  = 'Removes the Copilot button and app'
       Action = {
           Set-RegValue -Path 'HKCU:\Software\Policies\Microsoft\Windows\WindowsCopilot' -Name 'TurnOffWindowsCopilot' -Value 1
           Set-RegValue -Path 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsCopilot' -Name 'TurnOffWindowsCopilot' -Value 1
           Set-RegValue -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced' -Name 'ShowCopilotButton' -Value 0
           Remove-JunkApp -Pattern 'Microsoft.Copilot'
       } }
    @{ Id = 'recall'; Default = $true
       Title = 'Turn off Recall (screen snapshots)'
       Note  = 'Stops Windows saving pictures of your screen on Copilot+ PCs'
       Action = {
           Set-RegValue -Path 'HKCU:\Software\Policies\Microsoft\Windows\WindowsAI' -Name 'DisableAIDataAnalysis' -Value 1
           Set-RegValue -Path 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsAI' -Name 'DisableAIDataAnalysis' -Value 1
       } }
    @{ Id = 'widgets'; Default = $true
       Title = 'Turn off Widgets and news'
       Note  = 'No more news and weather panel popping up on the taskbar'
       Action = {
           Set-RegValue -Path 'HKLM:\SOFTWARE\Policies\Microsoft\Dsh' -Name 'AllowNewsAndInterests' -Value 0
       } }
    @{ Id = 'apps'; Default = $true
       Title = 'Remove preinstalled junk apps'
       Note  = 'Candy Crush, News, Weather, Solitaire, Clipchamp, Tips and similar'
       Action = { foreach ($p in $JunkApps) { Remove-JunkApp -Pattern $p } } }
    @{ Id = 'xbox'; Default = $false
       Title = 'Remove Xbox apps'
       Note  = 'Skip this one if you play PC games or use Game Bar'
       Action = { foreach ($p in $XboxApps) { Remove-JunkApp -Pattern $p } } }
    @{ Id = 'temp'; Default = $true
       Title = 'Clear temporary files'
       Note  = 'Frees disk space. Cannot be undone, and does not touch your documents'
       Action = { Clear-TempFiles } }
)

$Presets = [ordered]@{
    Basic       = @('ads', 'adid', 'bing', 'widgets')
    Recommended = @($Tweaks | Where-Object { $_.Default } | ForEach-Object { $_.Id })
    Aggressive  = @($Tweaks | ForEach-Object { $_.Id })
}

# ---------------------------------------------------------------- safety

function New-SafetyRestorePoint {
    if ($SkipRestorePoint -or $DryRun) { return $true }
    Write-Step 'Creating a System Restore point first (this can take a minute)'
    $freqKey = 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SystemRestore'
    $hadFreq = $false
    $oldFreq = $null
    try {
        if (Test-Path -Path $freqKey) {
            $k = Get-Item -Path $freqKey
            if ($k.GetValueNames() -contains 'SystemRestorePointCreationFrequency') {
                $hadFreq = $true
                $oldFreq = $k.GetValue('SystemRestorePointCreationFrequency')
            }
        }
        # Windows only allows one restore point a day unless this is 0.
        New-ItemProperty -Path $freqKey -Name 'SystemRestorePointCreationFrequency' -Value 0 -PropertyType DWord -Force | Out-Null
        Enable-ComputerRestore -Drive "$env:SystemDrive\" -ErrorAction Stop
        Checkpoint-Computer -Description "WinJunkFix $Script:Version" -RestorePointType 'MODIFY_SETTINGS' -ErrorAction Stop
        Write-Ok 'restore point created'
    } catch {
        Write-Note "Could not create a restore point: $($_.Exception.Message)"
        if (-not ($All -or $Only)) {
            $answer = Read-Host '    Continue without a restore point? (y/N)'
            if ($answer -notmatch '^[yY]') { return $false }
        }
    } finally {
        if ($hadFreq) {
            New-ItemProperty -Path $freqKey -Name 'SystemRestorePointCreationFrequency' -Value $oldFreq -PropertyType DWord -Force | Out-Null
        } else {
            Remove-ItemProperty -Path $freqKey -Name 'SystemRestorePointCreationFrequency' -ErrorAction SilentlyContinue
        }
    }
    return $true
}

function Save-Backup {
    if ($DryRun -or $Script:Backup.Count -eq 0) { return }
    New-Item -ItemType Directory -Path $Script:DataDir -Force | Out-Null
    $file = Join-Path $Script:DataDir ('backup-{0:yyyyMMdd-HHmmss}.json' -f (Get-Date))
    ConvertTo-Json -InputObject @($Script:Backup) -Depth 4 | Set-Content -Path $file -Encoding UTF8
    Write-Host ''
    Write-Host "  Your old settings are saved in $file" -ForegroundColor Gray
}

function Invoke-Undo {
    Write-Step 'Putting back the settings from the last run'
    $files = @(Get-ChildItem -Path $Script:DataDir, $Script:OldDataDir -Filter 'backup-*.json' -ErrorAction SilentlyContinue |
        Sort-Object -Property Name -Descending)
    if ($files.Count -eq 0) { Write-Note 'No saved settings found. Nothing to undo.'; return }
    $file = $files[0]
    $parsed = Get-Content -Raw -Path $file.FullName | ConvertFrom-Json
    $entries = New-Object System.Collections.ArrayList
    foreach ($e in $parsed) { [void]$entries.Add($e) }
    $entries.Reverse()
    foreach ($e in $entries) {
        if ($e.Kind -ne 'Registry') { continue }
        if ($DryRun) { Write-Ok "[dry run] would restore $($e.Path)\$($e.Name)"; continue }
        if ($e.Existed) {
            $value = $e.OldValue
            switch ($e.OldType) {
                'DWord'       { $value = [int]$value }
                'QWord'       { $value = [long]$value }
                'MultiString' { $value = [string[]]@($value) }
                'Binary'      { $value = [byte[]]@($value) }
            }
            if (-not (Test-Path -Path $e.Path)) { New-Item -Path $e.Path -Force | Out-Null }
            New-ItemProperty -Path $e.Path -Name $e.Name -Value $value -PropertyType $e.OldType -Force | Out-Null
        } else {
            Remove-ItemProperty -Path $e.Path -Name $e.Name -ErrorAction SilentlyContinue
        }
        Write-Ok "restored $($e.Name)"
    }
    if (-not $DryRun) {
        Rename-Item -Path $file.FullName -NewName ($file.Name -replace '^backup-', 'undone-')
    }
    Write-Host ''
    Write-Note 'Removed apps are not reinstalled. Get them back from the Microsoft Store, or use the restore point.'
    Write-Note 'Restart the computer to finish.'
    if (-not $DryRun) { Show-ThankYou }
}

# ---------------------------------------------------------------- menu

function Show-Menu {
    $selected = @{}
    foreach ($t in $Tweaks) { $selected[$t.Id] = [bool]$t.Default }
    while ($true) {
        Clear-Host
        Write-Banner
        for ($i = 0; $i -lt $Tweaks.Count; $i++) {
            $t = $Tweaks[$i]
            $mark = if ($selected[$t.Id]) { '[X]' } else { '[ ]' }
            Write-Host ('  {0,2}. {1} {2}' -f ($i + 1), $mark, $t.Title)
            Write-Host ('            {0}' -f $t.Note) -ForegroundColor DarkGray
        }
        Write-Host ''
        Write-Host '  Presets:  B = Basic (ads and tracking only)   R = Recommended   A = Aggressive (everything)'
        Write-Host '  Type numbers to switch single items on or off (example: 3 9)'
        Write-Host '  N = none   U = undo last run   Q = quit'
        $answer = Read-Host '  Press Enter to start'
        $answer = "$answer".Trim()
        if ($answer -eq '') { break }
        elseif ($answer -match '^[qQ]$') { return 'quit' }
        elseif ($answer -match '^[uU]$') { return 'undo' }
        elseif ($answer -match '^[bBrRaA]$') {
            $name = @{ b = 'Basic'; r = 'Recommended'; a = 'Aggressive' }[$answer.ToLower()]
            foreach ($t in $Tweaks) { $selected[$t.Id] = ($Presets[$name] -contains $t.Id) }
        }
        elseif ($answer -match '^[nN]$') { foreach ($t in $Tweaks) { $selected[$t.Id] = $false } }
        else {
            foreach ($part in ($answer -split '[\s,]+')) {
                $n = 0
                if ([int]::TryParse($part, [ref]$n) -and $n -ge 1 -and $n -le $Tweaks.Count) {
                    $id = $Tweaks[$n - 1].Id
                    $selected[$id] = -not $selected[$id]
                }
            }
        }
    }
    return @($Tweaks | Where-Object { $selected[$_.Id] })
}

# ---------------------------------------------------------------- main

function Invoke-WinJunkFix {
    Set-StrictMode -Version 2
    $ErrorActionPreference = 'Stop'
    # Hide Windows' own progress bars, which show in the system language.
    $ProgressPreference = 'SilentlyContinue'

    if (-not (Test-IsAdmin)) {
        Write-Host 'Asking Windows for administrator rights...'
        if ($PSCommandPath) {
            $passArgs = @()
            foreach ($k in $Script:BoundParams.Keys) {
                $v = $Script:BoundParams[$k]
                if ($v -is [System.Management.Automation.SwitchParameter]) { if ($v.IsPresent) { $passArgs += "-$k" } }
                else { $passArgs += "-$k"; $passArgs += ($v -join ',') }
            }
            Start-Process -FilePath 'powershell.exe' -Verb RunAs -ArgumentList (@('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', "`"$PSCommandPath`"") + $passArgs)
        } else {
            # Started with irm | iex: open an elevated window that downloads it again.
            Start-Process -FilePath 'powershell.exe' -Verb RunAs -ArgumentList @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-Command', "irm '$Script:SourceUrl' | iex")
        }
        return
    }

    $interactive = -not ($All -or $Undo -or $Only -or $Preset)

    if ($Undo) {
        Write-Banner
        Invoke-Undo
        return
    }

    $validIds = @($Tweaks | ForEach-Object { $_.Id })
    if ($Preset) {
        $match = @($Presets.Keys | Where-Object { $_ -eq $Preset })
        if ($match.Count -eq 0) { throw "Unknown preset '$Preset'. Use Basic, Recommended or Aggressive." }
        $Preset = $match[0]
    }
    if ($Only) {
        $wanted = @($Only | ForEach-Object { $_ -split ',' } | ForEach-Object { $_.Trim().ToLower() })
        $unknown = @($wanted | Where-Object { $validIds -notcontains $_ })
        if ($unknown.Count -gt 0) { throw "Unknown item(s): $($unknown -join ', '). Valid: $($validIds -join ', ')" }
        $chosen = @($Tweaks | Where-Object { $wanted -contains $_.Id })
    } elseif ($Preset) {
        $chosen = @($Tweaks | Where-Object { $Presets[$Preset] -contains $_.Id })
    } elseif ($All) {
        $chosen = @($Tweaks | Where-Object { $_.Default })
    } else {
        $chosen = @(Show-Menu)
        if ($chosen.Count -eq 1 -and $chosen[0] -is [string]) {
            if ($chosen[0] -eq 'undo') {
                Invoke-Undo
                Read-Host '  Press Enter to close' | Out-Null
            }
            return
        }
    }

    Write-Banner
    if ($chosen.Count -eq 0) { Write-Host '  Nothing selected. Nothing was changed.'; return }

    if (-not (New-SafetyRestorePoint)) { Write-Host '  Nothing was changed.'; return }
    try {
        foreach ($t in $chosen) {
            Write-Step $t.Title
            try { & $t.Action } catch { Write-Note "part of this step was skipped: $($_.Exception.Message)" }
        }
    } finally {
        Save-Backup
    }

    Write-Host ''
    if ($DryRun) {
        Write-Host "  Dry run finished: $Script:Changes change(s) would be made." -ForegroundColor Yellow
    } else {
        Write-Host "  Done: $Script:Changes change(s) made." -ForegroundColor Green
        Write-Host '  Restart the computer to finish. To undo, run this tool again and press U.' -ForegroundColor Green
        Show-ThankYou
    }
    if ($interactive) { Read-Host '  Press Enter to close' | Out-Null }
}

Invoke-WinJunkFix
