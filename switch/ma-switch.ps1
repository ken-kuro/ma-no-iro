# ma-switch for Windows: keep Ma no Iro in step with the system's light and dark.
#
# The same job as the ma-switch shell script: for each app that takes one
# fixed theme, overwrite the active theme file, ma-no-iro, with Byakuroku
# (day) or Kuromurasaki (night). See README.md.
#
#   powershell -File ma-switch.ps1            follow the Windows app mode
#   powershell -File ma-switch.ps1 light      Byakuroku
#   powershell -File ma-switch.ps1 dark       Kuromurasaki
#   powershell -File ma-switch.ps1 status     show what it would touch
#
# Windows PowerShell 5.1 or later, which ships with Windows. Not tested yet.

param([ValidateSet('auto', 'light', 'dark', 'status')][string]$Mode = 'auto')

function Get-SystemMode {
    $key = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize'
    $light = (Get-ItemProperty -Path $key -Name AppsUseLightTheme -ErrorAction SilentlyContinue).AppsUseLightTheme
    if ($light -eq 0) { 'dark' } else { 'light' }
}

function Switch-One([string]$App, [string]$Dir, [string]$Ext, [string]$To, [bool]$Dry) {
    $light = Join-Path $Dir "ma-no-iro-byakuroku$Ext"
    $dark = Join-Path $Dir "ma-no-iro-kuromurasaki$Ext"
    # Leave an app alone unless both flavors are installed.
    if (-not ((Test-Path $light) -and (Test-Path $dark))) { return }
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

$dry = $Mode -eq 'status'
if ($Mode -in 'auto', 'status') { $to = Get-SystemMode } else { $to = $Mode }
if ($dry) { "system appearance: $to" }

# To add an app, add a line here: its theme directory and file extension.
$claude = @(Get-ChildItem -Path $HOME -Directory -Filter '.claude*' -Force -ErrorAction SilentlyContinue |
    ForEach-Object { Join-Path $_.FullName 'themes' })
if ($env:CLAUDE_CONFIG_DIR) { $claude += Join-Path $env:CLAUDE_CONFIG_DIR 'themes' }
foreach ($dir in ($claude | Select-Object -Unique)) { Switch-One 'Claude Code' $dir '.json' $to $dry }

if ($env:CODEX_HOME) { $codex = $env:CODEX_HOME } else { $codex = Join-Path $HOME '.codex' }
Switch-One 'Codex CLI' (Join-Path $codex 'themes') '.tmTheme' $to $dry
