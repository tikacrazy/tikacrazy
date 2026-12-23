# Getting started with Tika Crazy's Mac apps

**English** · [Tiếng Việt](getting-started.vi.md)

Small, free apps that live in your Mac's menu bar. Install them all in about a minute, even if you have never used Terminal.

| App | What it does | Needs |
|---|---|---|
| [**Taskline**](https://github.com/tikacrazy/taskline) | A Windows-style taskbar: one button per window, a Start menu with search, and ⌥⇥ to switch windows | Accessibility access; Screen Recording is optional (window thumbnails) |
| [**Menuline**](https://github.com/tikacrazy/menuline) | Hides the menu bar icons you don't need | Nothing |
| [**Crispline**](https://github.com/tikacrazy/crispline) | Sharp text and brightness control for external displays | An Apple Silicon Mac |
| [**Clipline**](https://github.com/tikacrazy/clipline) | Keeps everything you copy and brings it back with ⌃⌥V | Accessibility, optional (to paste for you) |
| [**Shotline**](https://github.com/tikacrazy/shotline) | Screenshots with arrows, boxes, blur and text recognition | Screen Recording |
| [**Fanline**](https://github.com/tikacrazy/fanline) | Temperatures and fan control in your menu bar | Nothing to read temperatures; fan driver (asks password) to control fans |
| [**Pulseline**](https://github.com/tikacrazy/pulseline) | CPU, GPU, RAM, network, disk, battery, and top apps in your menu bar | Nothing |

Most of them need **macOS 14 Sonoma or later**; Taskline also runs on macOS 12 and Menuline on macOS 13. On an older Mac the installer skips the apps that can't run there. You don't have to install all of them: see "Only some apps" below.

## 1. Install

1. Open **Terminal**: press **⌘ Space**, type `Terminal`, press **Return**. A window with a blinking cursor opens.
2. Copy this line, paste it into Terminal (**⌘V**) and press **Return**:
   ```bash
   curl -fsSL https://raw.githubusercontent.com/tikacrazy/tikacrazy/main/install.sh | bash
   ```
3. Wait until it says **✅ Done**. It downloads each app from GitHub into your **Applications** folder. It doesn't ask for your password and changes nothing else.
4. You can close Terminal.

**Only some apps?** Put their names at the end, for example:
```bash
curl -fsSL https://raw.githubusercontent.com/tikacrazy/tikacrazy/main/install.sh | bash -s -- clipline shotline
```

**Not sure about running a command?** The script is short and you can [read it first](../install.sh). Or download each app yourself from its GitHub page (**Releases → the .zip file**), move it to Applications, and follow the [first-launch steps](install-mac-apps.md#1-open-the-app-the-first-time).

## 2. Open each app once

Open **Applications** in Finder and double-click each app. Its icon appears in the menu bar at the top right of the screen, and from then on it starts by itself when you log in.

| App | First thing to do |
|---|---|
| **Taskline** | macOS asks for **Accessibility** access: click **Open System Settings** and turn Taskline on. The taskbar appears at the bottom of the screen. Taskline hides the Dock so it doesn't cover the taskbar; you can change that in its Settings. Then hold **⌥** and press **⇥** to switch windows; to see thumbnails instead of icons, click **Turn On…** next to **Window thumbnails** in its Settings. |
| **Menuline** | Two small items appear in the menu bar: a divider **\|** and an arrow **‹ ›**. Hold **⌘** and drag the icons you don't need to the **left of the divider**, then click the arrow to hide them. |
| **Crispline** | Connect an external display, click the **display icon** in the menu bar and pick a size under your display. Click **Keep** when asked; if the screen looks wrong, just wait 15 seconds and it goes back. |
| **Clipline** | Copy a few things as usual, then press **⌃⌥V**, pick one and press **Return**. The first time, it asks for Accessibility access so it can paste for you. Without it, the item is copied and you press ⌘V yourself. |
| **Shotline** | Press **⇧⌘2** and drag over part of the screen. The first time, it asks for **Screen Recording** access: turn it on, then quit and reopen Shotline (its Settings has a **Quit & Reopen** button). |
| **Fanline** | Temperatures appear immediately in the menu bar. To control fans, open **Settings… → Install Fan Helper…** (macOS asks for your administrator password). Quit Macs Fan Control first if you are running it. |
| **Pulseline** | CPU, RAM, and network appear immediately in the menu bar. Click the icon to see all metrics and Top Apps (hold **⌥** for Force Quit). |

macOS asks for these permissions because these apps work with other apps' windows or the screen. Each one is explained, step by step, in the [permissions guide](install-mac-apps.md), together with what to do if a switch is on but the app still can't do its job.


## 3. Keyboard shortcuts at a glance

⌃ is Control, ⌥ is Option, ⌘ is Command, ⇧ is Shift.

| App | Shortcut | What it does |
|---|---|---|
| Taskline | ⌃⌥S | Open or close the Start menu |
| | ⌃⌥1 … ⌃⌥9 | Switch to taskbar button 1 to 9 |
| | ⌃⌥D | Show the desktop |
| | ⌃⌥T | Show or hide the taskbar |
| | ⌥⇥ | Switch windows: hold ⌥, press ⇥ to move, let go to switch. While it's open, S searches, W closes, M minimizes |
| | ⌥\` | Switch between windows of the current app |
| Menuline | ⌃⌥M | Show or hide the hidden icons |
| Crispline | ⌃⌥⌘↑ / ⌃⌥⌘↓ | Brighter / darker (the display under the pointer) |
| Clipline | ⌃⌥V | Open the clipboard history (type to search, Return to paste, ⌘1–9 for the first nine) |
| Shotline | ⇧⌘2 | Take a screenshot: drag an area or click a window |
| | ⌥⌘T | Copy the text in an area of the screen |
| | ⌃⌥⇧T | Copy the text in the same area again |

Most shortcuts can be changed or turned off in each app's **Settings** (click its menu bar icon, then **Settings…**).

## 4. Updating

Each app checks for a new version once a day and tells you when one is out. To update everything at once, run the same install line again: apps that are already up to date are skipped, and running apps are restarted.

## 5. Removing apps

**One app:** click its menu bar icon and choose **Quit**, then drag it from **Applications** to the Trash. If it still shows under **System Settings → General → Login Items** or in **Privacy & Security**, remove it there too. A few apps keep something extra:

- **Taskline** puts the Dock back to normal when you quit it.
- **Crispline** puts your displays back to normal when you quit it.
- **Clipline** keeps your clipboard history in `~/Library/Application Support/Clipline`. Delete that folder to remove it (in Finder: **Go → Go to Folder…** and paste the path).
- **Fanline**: if you installed the fan helper, click **Uninstall Fan Helper…** in Fanline's Settings *before* moving `Fanline.app` to the Trash.

**All of them:** quit each app, then paste this in Terminal. It moves them to the Trash (so you can still take them back), removes Clipline's history, and removes Fanline's helper (asks for your password if installed):
```bash
for a in Taskline Menuline Crispline Clipline Shotline Fanline Pulseline; do osascript -e "tell application \"$a\" to quit" 2>/dev/null; done
for a in Taskline Menuline Crispline Clipline Shotline Fanline Pulseline; do [ -d "/Applications/$a.app" ] && mv "/Applications/$a.app" ~/.Trash/; done
rm -rf ~/Library/Application\ Support/Clipline
sudo launchctl bootout system/io.github.tikacrazy.fanline.helper 2>/dev/null || true
sudo rm -f /Library/PrivilegedHelperTools/io.github.tikacrazy.fanline.helper /Library/LaunchDaemons/io.github.tikacrazy.fanline.helper.plist
```

## Questions

**Are these apps safe?** They are open source: anyone can read every line of code on GitHub. They collect no data. The only thing they send over the internet is a daily check for a new version (to `api.github.com`), which you can turn off in Settings. Clipline and Shotline never upload what you copy or capture.

**Why does macOS warn that it can't verify the developer?** Apple only stops warning about apps whose developer pays for a yearly Apple developer account. These apps are free and don't have one. Installed with the line above, macOS doesn't show this warning; installed from a downloaded .zip, it shows it once ([what to do](install-mac-apps.md#1-open-the-app-the-first-time)).

**Why did macOS ask for my password?** Only macOS asks, in its own window, when you change a privacy setting or when you install/remove Fanline's privileged fan helper. The apps never see your password. If an app window ever asks for your password, don't type it and please report it.

**I can't see an app's icon in the menu bar.** The menu bar may be full: on MacBooks with a notch, icons that don't fit are hidden behind the notch. Use Menuline to hide the icons you don't need, or quit some apps. If Menuline is hiding the icon, click its arrow **‹ ›** or press **⌃⌥M**. You can always open an app's Settings by opening the app again from Applications.

**A shortcut doesn't work.** Another app may be using the same keys. Pick another shortcut in the app's Settings.

**Something else is wrong.** Open an issue on the app's GitHub page (**Issues → New issue**) with your macOS version and what you see. Screenshots help.
