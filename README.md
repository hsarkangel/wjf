# Windows Junk Remover

A small, free-to-read PowerShell tool that cleans the junk out of Windows 10 and 11:
preinstalled games and trial apps, ads in the Start menu, Bing in search, Copilot,
Recall, Widgets and extra data sent to Microsoft.

It is careful by design:
- it creates a **System Restore point** before changing anything;
- it **saves every setting it changes**, so you can undo with one key;
- it shows a **menu** so you choose what to clean;
- **Xbox apps stay** unless you pick them (gamers need them).

## How to use

1. Download and unzip the folder.
2. Double-click **Run-JunkRemover.bat** and click **Yes** when Windows asks for permission.
   If Windows shows "Windows protected your PC", click **More info > Run anyway**.
3. Type the numbers of anything you want to switch on or off, then press **Enter**.
4. Restart the computer.

To undo, run it again and press **U**. Removed apps come back from the Microsoft Store,
or with the restore point.

## Options (for technicians)

```powershell
.\JunkRemover.ps1 -All               # recommended set, no questions
.\JunkRemover.ps1 -All -DryRun       # list what would change, change nothing
.\JunkRemover.ps1 -Only ads,bing     # only these items
.\JunkRemover.ps1 -Undo              # restore the settings from the last run
.\JunkRemover.ps1 -SkipRestorePoint  # skip the restore point
```

Items: `ads`, `adid`, `telemetry`, `bing`, `copilot`, `recall`, `widgets`, `apps`, `xbox`, `temp`.

Backups are saved in `C:\ProgramData\WindowsJunkRemover`.

## Tests

Every push runs on a real Windows machine in GitHub Actions: lint, a dry run, then
apply and undo with checks that each setting changed and came back.
