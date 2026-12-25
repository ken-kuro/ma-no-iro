# ma-switch for Windows: keep Ma no Iro in step with the system's light and dark.
#
# The same job as the ma-switch shell script: for each app that takes one
# fixed theme, overwrite the active theme file, ma-no-iro, with Byakuroku
# (day) or Kuromurasaki (night). See README.md.
#
#   powershell -File ma-switch.ps1             follow the Windows app mode
#   powershell -File ma-switch.ps1 light       Byakuroku
#   powershell -File ma-switch.ps1 dark        Kuromurasaki
#   powershell -File ma-switch.ps1 status      show what it would touch
#   powershell -File ma-switch.ps1 install     switch on every change, from each logon
#   powershell -File ma-switch.ps1 uninstall   remove that
#   powershell -File ma-switch.ps1 watch       what install runs: wait for changes
#
# Windows PowerShell 5.1 or later, which ships with Windows. Not tested yet.

param([ValidateSet('auto', 'light', 'dark', 'status', 'watch', 'install', 'uninstall')][string]$Mode = 'auto')

$task = 'ma-switch'
$personalize = 'Software\Microsoft\Windows\CurrentVersion\Themes\Personalize'

# The flavors are read from this repository's ports directory, so the app
# lists one theme, not three.
$ports = Join-Path (Split-Path -Parent $PSScriptRoot) 'ports'

function Get-SystemMode {
    $light = (Get-ItemProperty -Path "HKCU:\$personalize" -Name AppsUseLightTheme -ErrorAction SilentlyContinue).AppsUseLightTheme
    if ($light -eq 0) { 'dark' } else { 'light' }
}

function Switch-One([string]$App, [string]$Port, [string]$Dir, [string]$Ext, [string]$To, [bool]$Dry) {
    $light = Join-Path $ports "$Port\themes\ma-no-iro-byakuroku$Ext"
    $dark = Join-Path $ports "$Port\themes\ma-no-iro-kuromurasaki$Ext"
    # Leave an app alone unless it has a themes directory.
    if (-not (Test-Path $Dir)) { return }
    if (-not ((Test-Path $light) -and (Test-Path $dark))) { Write-Warning "no $Port flavors in $ports"; return }
    if ($To -eq 'dark') { $src = $dark; $flavor = 'kuromurasaki' } else { $src = $light; $flavor = 'byakuroku' }
    $active = Join-Path $Dir "ma-no-iro$Ext"
    $text = [IO.File]::ReadAllText($src)
    if ($App -eq 'Claude Code') {
        # The display name tells the active theme apart in /theme.
        $text = $text -replace '"name": "Ma no Iro [A-Za-z]*"', '"name": "Ma no Iro"'
    }
    $same = (Test-Path $active) -and ([IO.File]::ReadAllText($active) -ceq $text)
    if ($Dry) {
        if ($same) { $verb = 'is' } else { $verb = 'would become' }
        '{0,-12} {1}  {2} {3}' -f $App, $active, $verb, $flavor
        return
    }
    if ($same) { return }
    $tmp = "$active.tmp"
    [IO.File]::WriteAllText($tmp, $text, (New-Object Text.UTF8Encoding $false))
    # Moved into place in one step, so a watching app never reads half a file.
    Move-Item -Force $tmp $active
    '{0,-12} {1} -> {2}' -f $App, $active, $flavor
}

# To add an app, add a line here: its port, theme directory and file extension.
function Switch-All([string]$To, [bool]$Dry) {
    $claude = @(Get-ChildItem -Path $HOME -Directory -Filter '.claude*' -Force -ErrorAction SilentlyContinue |
        ForEach-Object { Join-Path $_.FullName 'themes' })
    if ($env:CLAUDE_CONFIG_DIR) { $claude += Join-Path $env:CLAUDE_CONFIG_DIR 'themes' }
    foreach ($dir in ($claude | Select-Object -Unique)) { Switch-One 'Claude Code' 'claude-code' $dir '.json' $To $Dry }

    if ($env:CODEX_HOME) { $codex = $env:CODEX_HOME } else { $codex = Join-Path $HOME '.codex' }
    Switch-One 'Codex CLI' 'codex' (Join-Path $codex 'themes') '.tmTheme' $To $Dry
}

# Windows keeps the app mode in the registry and tells anyone who asks when
# that value changes. This asks, then sleeps until Windows says so.
function Watch-Mode {
    $sid = [Security.Principal.WindowsIdentity]::GetCurrent().User.Value
    $key = "$sid\$personalize".Replace('\', '\\')
    $query = "SELECT * FROM RegistryValueChangeEvent WHERE Hive='HKEY_USERS' " +
        "AND KeyPath='$key' AND ValueName='AppsUseLightTheme'"
    Register-CimIndicationEvent -Namespace 'root\default' -Query $query -SourceIdentifier $task | Out-Null
    Switch-All (Get-SystemMode) $false
    while ($true) {
        Wait-Event -SourceIdentifier $task | Remove-Event
        Switch-All (Get-SystemMode) $false
    }
}

switch ($Mode) {
    'status' {
        $to = Get-SystemMode
        "system appearance: $to"
        Switch-All $to $true
    }
    'watch' { Watch-Mode }
    'install' {
        $run = "-NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File `"$PSCommandPath`" watch"
        $action = New-ScheduledTaskAction -Execute 'powershell.exe' -Argument $run
        $trigger = New-ScheduledTaskTrigger -AtLogOn -User $env:USERNAME
        $settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -ExecutionTimeLimit 0
        Register-ScheduledTask -TaskName $task -Action $action -Trigger $trigger -Settings $settings -Force | Out-Null
        Start-ScheduledTask -TaskName $task
        "installed the scheduled task '$task'"
        "it runs $PSCommandPath"
        'keep that file where it is, or run install again after moving it'
    }
    'uninstall' {
        Stop-ScheduledTask -TaskName $task -ErrorAction SilentlyContinue
        Unregister-ScheduledTask -TaskName $task -Confirm:$false -ErrorAction SilentlyContinue
        "removed the scheduled task '$task'"
    }
    'auto' { Switch-All (Get-SystemMode) $false }
    default { Switch-All $Mode $false }
}
