# WinJunkFix

Clean the junk out of Windows 10 and 11 in a couple of minutes: preinstalled games and
trial apps, ads in the Start menu, Bing in search, Copilot, Recall, Widgets and extra
data sent to Microsoft.

## Quick start

Right-click the Start button, open **Terminal (Admin)** or **Windows PowerShell (Admin)**, and paste:

```powershell
irm hsarkangel.github.io/wjf | iex
```

Then pick a preset and press **Enter**:

| Preset | What it does |
| --- | --- |
| **Basic** | Ads, suggestions, advertising ID, Bing in search, Widgets. Zero risk. |
| **Recommended** | Basic, plus less data to Microsoft, Copilot, Recall, junk apps and temp files. |
| **Aggressive** | Everything, including the Xbox apps. Skip it if you play PC games. |

You can also switch single items on or off by number.

## Safe by design

- Creates a **System Restore point** before changing anything.
- **Saves every setting it changes.** Run it again and press **U** to undo.
- Open source: read every line before you run it.
- Tested on every change on a real Windows machine (apply, check, undo, check).

## Prefer not to paste commands?

Download this folder (**Code > Download ZIP**), unzip it and double-click **Run-WinJunkFix.bat**.

## Want a faster PC?

This tool is the bonus chapter of **Slow PC? Speed Up Windows in 45 Minutes**, a step-by-step
guide by a working computer repair technician.
