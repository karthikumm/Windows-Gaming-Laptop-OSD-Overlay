<img width="1920" height="1080" alt="2026-12-17 20_32_57-Greenshot" src="https://github.com/user-attachments/assets/e0e01bbb-bbf3-496b-b4d7-56dd7baf9e34" />
<img width="1920" height="1080" alt="2026-12-17 20_33_04-Greenshot" src="https://github.com/user-attachments/assets/eb42ba2c-f53f-4f12-b350-43243bc14f06" />
<img width="1920" height="1080" alt="2026-12-17 20_33_09-Greenshot" src="https://github.com/user-attachments/assets/880eb8cb-a7c0-4f70-94c3-c2b78d54434a" />



# Windows Gaming Laptop OSD Overlay

**A Windows gaming-style OSD for battery-aware power switching.** Built with AutoHotkey v2, this project monitors battery and charger status, switches Windows power plans when AC power changes, adjusts brightness, and displays centered notifications.

[Get v1.0](https://github.com/karthikumm/Windows-Gaming-Laptop-OSD-Overlay/releases/latest) · [Installation](#installation) · [Keyboard shortcuts](#keyboard-shortcuts)

> The 80% Battery Limit alert is a reminder only; it does not stop or limit battery charging.

## Contents

- [Features](#features)
- [Power Modes](#power-modes)
- [Automatic Charger and Battery Behavior](#automatic-charger-and-battery-behavior)
- [Keyboard Shortcuts](#keyboard-shortcuts)
- [Requirements](#requirements)
- [Quick Start](#quick-start)
- [Installation](#installation)
- [Automatic Startup with Windows](#automatic-startup-with-windows)
- [AutoHotkey v2 Documentation](#autohotkey-v2-documentation)
- [Troubleshooting](#troubleshooting)
- [Third-Party Licenses](#third-party-licenses)
- [Credits and Acknowledgements](#credits-and-acknowledgements)
- [Social Links](#social-links)

## Features

- **ECO Mode**
- **Balanced Mode**
- **Performance Mode**
- **Automatic charger detection**
- **Automatic power mode switching**
- **Battery percentage detection**
- **Low Battery Alert at 25%**
- **Battery Limit Alert at 80%**
- **Windows Power Plan switching**
- **Screen brightness adjustment**
- **Gaming-style centered OSD**
- **Automatic popup hiding after 2.5 seconds**
- **Keyboard shortcuts for manual control**
- **Battery alert testing shortcuts**

## Power Modes

| Mode | Windows Power Plan GUID | Screen Brightness |
|---|---|---:|
| ECO | `a1841308-3541-4fab-bc81-f71556f20b4a` | 35% |
| Balanced | `381b4222-f694-41f0-9685-ff5bb260df2e` | 65% |
| Performance | `8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c` | 100% |

The script applies a mode only after the Windows power-plan command completes successfully. If the power plan cannot be activated, the script shows a **Power Plan Error** OSD instead.

## Automatic Charger and Battery Behavior

The script checks the Windows power status every 250 milliseconds.

### Automatic mode switching

- When the charger connects, the script switches to **Performance** mode.
- When the charger disconnects:
  - If the battery level is above 50%, it switches to **Balanced** mode.
  - If the battery level is 50% or lower, it switches to **ECO** mode.

The script checks the charger state for changes before switching modes automatically. Changing battery percentage alone does not trigger the automatic mode switching unless the charger connection state changes.

### Battery alerts

- **Low Battery Alert:** Appears when running on battery and the battery is 25% or lower.
- **Battery Limit Alert:** Appears while charging and the battery reaches 80% or higher.
- The Low Battery alert flag resets when AC power is connected or the battery rises above 25%.
- The Battery Limit alert flag resets when AC power is disconnected or the battery drops below 80%.

Battery alerts can also be tested manually with the shortcuts listed below.

## Keyboard Shortcuts

| Shortcut | Action |
|---|---|
| `Ctrl + Alt + 1` | Switch to ECO Mode |
| `Ctrl + Alt + 2` | Switch to Balanced Mode |
| `Ctrl + Alt + 3` | Switch to Performance Mode |
| `F7` | Preview ECO Mode HUD |
| `F8` | Preview Balanced Mode HUD |
| `F9` | Preview Performance Mode HUD |
| `Ctrl + Alt + F7` | Test Low Battery Alert |
| `Ctrl + Alt + F8` | Test Battery Limit Alert |
| `Ctrl + Alt + Esc` | Exit Script |

All mode HUDs are centered on the screen and automatically hide after 2.5 seconds.

## Requirements

- Windows 10 or Windows 11
- AutoHotkey v2.0
- The existing `.ahk` script file
- WMI screen-brightness support for automatic brightness adjustment
- The configured Windows power plans must exist and be accepted by `powercfg`

Brightness changes depend on your laptop or monitor exposing the required Windows WMI brightness interface. Some external monitors, desktops, and virtual machines may not support this brightness-control method.

Battery detection depends on Windows reporting valid battery and AC status. If Windows returns an unavailable battery status, the script skips the corresponding battery check.

## Quick Start

1. Install **AutoHotkey v2.0** from the [official AutoHotkey website](https://www.autohotkey.com/).
2. Open [the v1.0 release](https://github.com/karthikumm/Windows-Gaming-Laptop-OSD-Overlay/releases/latest), download its **Source code (zip)**, and extract it.
3. Double-click `Test.ahk`. If Windows asks which app to use, select AutoHotkey v2.

See the [full installation guide](#installation) for verification, troubleshooting, and startup instructions.

## Built with AutoHotkey v2

This project uses **AutoHotkey v2** for keyboard shortcuts, battery monitoring, power mode switching, Windows power-plan activation, screen brightness adjustment, and on-screen display functionality.

## Credits and Acknowledgements

- **AutoHotkey v2**: The scripting language used to build this project.
- Official AutoHotkey website: [https://www.autohotkey.com/](https://www.autohotkey.com/)
- Official AutoHotkey v2 documentation: [https://www.autohotkey.com/docs/v2/](https://www.autohotkey.com/docs/v2/)

AutoHotkey is an independent open-source project. This project is not officially affiliated with or endorsed by AutoHotkey.

For a separate record of AutoHotkey attribution and licensing references, see [AUTOHOTKEY-CREDITS.txt](AUTOHOTKEY-CREDITS.txt).

## AutoHotkey v2 Documentation

The repository includes an offline AutoHotkey v2 documentation snapshot that matches the version used for the bundled runtime.

### Read the HTML documentation

1. In the repository, open `third_party/AutoHotkey/v2.0.34/source/AutoHotkeyDocs-8b93574cc490169f0da79200fc5b54e4d02992c9-source.zip`.
2. Select **Extract All** and extract it to a folder.
3. Open `AutoHotkeyDocs-2/docs/index.htm` in a web browser.
4. The documentation license is available at `AutoHotkeyDocs-2/docs/license.htm`.

No compiler or additional software is needed to read the HTML documentation.

### Open the compiled help file

The bundled runtime also includes `third_party/AutoHotkey/v2.0.34/runtime/AutoHotkey.chm`. Double-click it to open the compiled AutoHotkey help.

### About building a CHM file

The source archive intentionally does not include Microsoft's HTML Help Workshop installer or its bundled help files. These are not needed to read the documentation or run this project. To build a CHM file, obtain HTML Help Workshop from [Microsoft's official HTML Help downloads](https://learn.microsoft.com/en-us/previous-versions/windows/desktop/htmlhelp/microsoft-html-help-downloads) and review its [End-User License Agreement](https://learn.microsoft.com/en-us/previous-versions/windows/desktop/htmlhelp/html-help-end-user-license-agreement). Do not install it unless you need to build CHM documentation.

## Third-Party Licenses

The root [LICENSE](LICENSE) applies to this project's own files. Bundled AutoHotkey runtime and documentation files are separate third-party works with their own license terms. See [THIRD-PARTY-NOTICES.txt](third_party/AutoHotkey/v2.0.34/THIRD-PARTY-NOTICES.txt) and the license files included with those components.

## Social Links

- Discord: [https://discord.gg/Q5XZcsafBt](https://discord.gg/Q5XZcsafBt)
- LinkedIn: [https://www.linkedin.com/in/karthikumm](https://www.linkedin.com/in/karthikumm)
- Instagram: [https://www.instagram.com/karthikumm](https://www.instagram.com/karthikumm)

## Installation

### Step 1: Download and install AutoHotkey v2

1. Open the official AutoHotkey website:

   [https://www.autohotkey.com/](https://www.autohotkey.com/)

2. Download the Windows installer or version for AutoHotkey v2.
3. Run the installer and complete the installation.
4. Use **AutoHotkey v2** for this project. AutoHotkey v1 is not compatible with this script.

### Step 2: Verify that AutoHotkey v2 is installed

Open a terminal and run:

```powershell
Get-Command AutoHotkey64.exe -ErrorAction SilentlyContinue
```

You can also open the Windows Start menu and search for:

- `AutoHotkey`
- `AutoHotkey64`
- `AutoHotkey v2`

The script uses:

```text
#Requires AutoHotkey v2.0
```

If an incompatible version is launched, update or select AutoHotkey v2 from the Windows file-association options.

### Step 3: Create or open an `.ahk` file

Create a plain text file and give it the `.ahk` extension, for example:

```text
Test.ahk
```

Do not use a plain `.txt` extension. You can also open the existing `Test.ahk` file from this repository.

### Step 4: Paste or save the existing script

Open `Test.ahk` in a text editor such as Notepad or Visual Studio Code.

Keep the original script contents unchanged. Save the file with:

- Encoding: UTF-8 is recommended.
- Extension: `.ahk`
- Script line: `#Requires AutoHotkey v2.0`

### Step 5: Run the script

Double-click `Test.ahk`.

Windows may ask which application should open the file. Choose **AutoHotkey v2** or **AutoHotkey64.exe**.

The script can also be started from PowerShell:

```powershell
& "C:\Program Files\AutoHotkey\v2\AutoHotkey64.exe" ".\Test.ahk"
```

Adjust the executable path if AutoHotkey v2 is installed in a different location.

### Step 6: Check the Windows system tray

After starting the script:

1. Look in the Windows notification area near the clock.
2. Select the small hidden-icons arrow if the AutoHotkey icon is not visible.
3. The AutoHotkey icon indicates that the script is running.

Right-clicking the AutoHotkey tray icon provides access to script controls provided by AutoHotkey.

### Step 7: Exit the script

Use the keyboard shortcut:

```text
Ctrl + Alt + Esc
```

You can also right-click the AutoHotkey system-tray icon and choose the option to exit the script.

## Automatic Startup with Windows

To start the script automatically when Windows starts:

1. Press `Win + R`.
2. Enter:

   ```text
   shell:startup
   ```

3. Press Enter.
4. The Windows Startup folder will open.
5. Right-click inside the folder.
6. Select **New**, then **Shortcut**.
7. Enter the full path to `Test.ahk`, or select the `.ahk` file and finish creating the shortcut.
8. Restart Windows or sign out and sign in again to test startup behavior.

The script path must remain available. Do not move or delete `Test.ahk` after adding it to Startup.

## Troubleshooting

### The script does not start

- Confirm that AutoHotkey v2 is installed.
- Confirm that the file is saved with a `.ahk` extension.
- Right-click `Test.ahk` and open it with AutoHotkey v2.
- Check the script location for special characters or restrictions.

### AutoHotkey v1 and v2 compatibility error

This script requires AutoHotkey v2.0 and begins with:

```text
#Requires AutoHotkey v2.0
```

If AutoHotkey v1 starts the script:

1. Install AutoHotkey v2.
2. Right-click `Test.ahk`.
3. Select **Open with**.
4. Choose **Choose another app**.
5. Select AutoHotkey v2 or `AutoHotkey64.exe`.
6. Enable the option to always use that application for `.ahk` files.

### The OSD does not appear

- Confirm the script is running in the system tray.
- Try a mode shortcut:

  ```text
  Ctrl + Alt + 1
  ```

- Try a preview shortcut:

  ```text
  F7
  F8
  F9
  ```

- The HUD hides automatically after 2.5 seconds.
- Confirm the script has not stopped with an error.

### Power plan switching fails

The script shows a **Power Plan Error** HUD if `powercfg /setactive` fails.

Check that the following power-plan GUIDs exist on the PC:

```text
ECO:
a1841308-3541-4fab-bc81-f71556f20b4a

Balanced:
381b4222-f694-41f0-9685-ff5bb260df2e

Performance:
8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c
```

Open Command Prompt or PowerShell and list available power plans:

```powershell
powercfg /list
```

The script will not create missing power plans. Windows power-plan availability is hardware-, manufacturer-, and configuration-dependent.

### Brightness does not change

- Confirm the device exposes WMI monitor-brightness support.
- Desktops and external monitors may not support the WMI brightness method used by the script.
- Windows or the laptop manufacturer may require supported drivers.
- Try a manual mode shortcut after confirming the power plan changed successfully.

### Battery percentage is unavailable

- Confirm Windows is reporting battery status in the system tray.
- Restart Windows if battery information is unavailable after a hardware or driver change.
- Install the battery and chipset drivers provided by the laptop manufacturer.
- A desktop or virtual machine may return `255` for unavailable battery status.
- In that situation, the script skips the corresponding battery check or alert.
