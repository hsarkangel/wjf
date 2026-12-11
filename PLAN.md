# PLAN - Windows Junk Remover v1.0

Goal: a small, reversible PowerShell tool that removes preinstalled junk and turns off
ads, tracking and AI extras. Tweaks only, no app installer.

## Files
- `JunkRemover.ps1` - the tool (Windows PowerShell 5.1, ASCII only)
- `Run-JunkRemover.bat` - double-click launcher for non-technical users
- `tests/Test-ApplyUndo.ps1` - applies all tweaks, checks values, undoes, checks restore
- `.github/workflows/test.yml` - runs lint (PSScriptAnalyzer), dry run and apply/undo on a Windows runner
- `README.md` - how to use

## Safety
- System Restore point before any change (skippable with -SkipRestorePoint)
- Every registry change saved to `%ProgramData%\WindowsJunkRemover\backup-*.json`
- `-Undo` restores the latest backup; `-DryRun` changes nothing
- Xbox apps are off by default (gamers need them)

## Edge cases
- Restore point limit (1 per 24h): frequency key set to 0 during creation, then put back
- Windows Server / no System Restore: warns and asks (or continues with -All)
- Apps not installed: skipped. Locked temp files: skipped
- Not admin: relaunches itself elevated
- Removed apps are NOT reinstalled by -Undo (Microsoft Store or restore point)

## Rollback
- On a PC: `JunkRemover.ps1 -Undo`, or System Restore to the point it created
- Repo: revert the commit
