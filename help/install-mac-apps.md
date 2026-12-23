# Opening Tika Crazy apps on your Mac

**English** · [Tiếng Việt](install-mac-apps.vi.md)

> New to these apps? Start with the [getting started guide](getting-started.md).

This guide covers [Taskline](https://github.com/tikacrazy/taskline), [Menuline](https://github.com/tikacrazy/menuline), [Crispline](https://github.com/tikacrazy/crispline), [Clipline](https://github.com/tikacrazy/clipline) and [Shotline](https://github.com/tikacrazy/shotline). They are free, open source, and not notarized by Apple (notarization needs a paid Apple developer account). So macOS asks you to confirm two things that it doesn't ask for App Store apps:

1. That you want to open the app at all, the **first time only**.
2. For some apps, **Accessibility** or **Screen Recording** access, so the app can work with other apps' windows, keys, or screen regions.

| App | Open Anyway (first launch) | Accessibility | Other |
|---|---|---|---|
| Taskline | Yes | **Needed** to list and control windows | **Screen Recording**, optional: window thumbnails in the ⌥⇥ switcher. Asks to control Finder only when you choose Empty Trash |
| Clipline | Yes | Optional: lets it paste for you (press ⌘V) | — |
| Shotline | Yes | Not needed | **Screen Recording**, needed to take screenshots (not to read text from a copied image) |
| Menuline | Yes | Not needed | — |
| Crispline | Yes | Not needed | — |

> **About your password.** In the steps below, macOS may ask for your Mac password or Touch ID. That box comes from macOS itself (it shows a lock and your user name) and the app never sees what you type. None of these apps ever asks for your password in its own window. If one seems to, don't type it, and please [report it](https://github.com/tikacrazy/taskline/issues).

## 1. Open the app the first time

1. Move the app (for example **Taskline.app**) to your **Applications** folder, then double-click it.
2. macOS says **"Taskline" Not Opened** (or *can't be opened because Apple cannot check it for malicious software*). Click **Done**. Don't click Move to Trash.
3. Open **System Settings → Privacy & Security** and scroll down to the **Security** section.
4. Next to **"Taskline" was blocked to protect your Mac**, click **Open Anyway**. This button only shows for about an hour after step 2, so if you don't see it, double-click the app again first.
5. Enter your Mac password or use Touch ID when macOS asks.
6. In the last box, click **Open Anyway** again.

That's it: from now on the app opens normally, also after updates.

> **Installed with the one-line installer or Homebrew?** Then macOS doesn't ask this, and you can skip to step 2.

<details>
<summary>Prefer the Terminal?</summary>

One command does the same as steps 2–6. It removes the "downloaded from the internet" mark from the app:

```bash
xattr -dr com.apple.quarantine /Applications/Taskline.app
```

Replace `Taskline` with the app's name. It doesn't need your password.
</details>

> On older macOS versions (before 15 Sequoia) you can also right-click the app, choose **Open**, then **Open** again.

## 2. Allow Accessibility (Taskline, Clipline)

The app asks the first time it needs it. To turn it on:

1. Click the button in the message that opens the settings (**Open System Settings** for Taskline, **Open Accessibility Settings** for Clipline), or open **System Settings → Privacy & Security → Accessibility** yourself.
2. Turn on the switch next to the app. macOS may ask for your password or Touch ID.
3. Go back to the app. Taskline shows your windows right away; Clipline pastes the next item you choose.

If the app isn't in the list, click **+** at the bottom, pick the app in **Applications**, and turn it on.

**What it's used for.** Taskline reads window titles and positions, and focuses, minimizes or closes the window you choose. If you pick ⌘⇥ as its window switcher shortcut, it also catches that one key combination (and ⌘\`). Clipline only presses ⌘V for you after you choose an item. Neither app records what you type or sends anything anywhere. You can turn the switch off at any time: Taskline then shows nothing, and Clipline copies the item so you can press ⌘V yourself.

## 3. Allow Screen Recording (Shotline, Taskline thumbnails)

Shotline asks the first time you press `⇧⌘2` or `⌥⌘T`. To turn it on:

1. Click **Open Settings** in the message, or open **System Settings → Privacy & Security → Screen & System Audio Recording** yourself.
2. Turn on the switch next to **Shotline**. macOS may ask for your password or Touch ID.
3. **Quit and reopen Shotline** (Shotline shows a **Quit & Reopen** button in Settings) so macOS applies the permission.
4. On macOS 15 Sequoia and later, macOS periodically asks whether you want to keep allowing Screen Recording—choose **Allow**.

**What it's used for.** Shotline only captures the screen when you press a capture shortcut. Captured images stay in memory, are never saved to disk unless you click **Save**, and are never sent anywhere. You can still use **Read Text from Copied Image** without this permission.

**Taskline (optional).** The ⌥⇥ window switcher works without this permission and shows app icons. To see window thumbnails, click **Turn On…** next to **Window thumbnails** in Taskline's Settings, turn on the switch next to **Taskline**, then quit and reopen Taskline. Thumbnails are taken only while the switcher is open or you point at a taskbar button, stay in memory, and are never saved or sent anywhere.

## 4. Fanline fan driver (optional, only for fan control)

Reading temperatures and fan RPM in Fanline needs **no password** and installs nothing extra. If you want to change fan speeds, open **Fanline → Settings… → Install Fan Helper…**.

- **Why macOS asks for your password:** controlling SMC fan speeds requires root privileges. macOS shows its own administrator prompt; Fanline never sees your password.
- **What it installs:** two root-owned files:
  - `/Library/PrivilegedHelperTools/io.github.tikacrazy.fanline.helper`
  - `/Library/LaunchDaemons/io.github.tikacrazy.fanline.helper.plist`
- **How to remove it:** click **Uninstall Fan Helper…** in Fanline's Settings, or run:
  ```bash
  sudo launchctl bootout system/io.github.tikacrazy.fanline.helper 2>/dev/null || true
  sudo rm -f /Library/PrivilegedHelperTools/io.github.tikacrazy.fanline.helper /Library/LaunchDaemons/io.github.tikacrazy.fanline.helper.plist
  ```

## 5. Other messages you may see

- **"Background Items Added"**: shown when an app turns on Launch at Login. This is expected. You can turn it off in the app's Settings or under **System Settings → General → Login Items**.
- **"Taskline" wants access to control "Finder"**: only when you choose **Empty Trash** in Taskline. Click **Allow** to empty the Trash from the taskbar.

## Something isn't working?

- **The app is on, but Taskline shows no windows** (or Clipline doesn't paste): in **Privacy & Security → Accessibility**, select the app, click **−** to remove it, then add it again with **+** and turn it on. Quit and reopen the app.
- **Screen Recording is on, but Shotline still can't capture**: in **Privacy & Security → Screen & System Audio Recording**, select **Shotline**, click **−** to remove it, add it again with **+** and turn it on, then quit and reopen Shotline.
- **Open Anyway isn't there**: double-click the app again, then look again within a minute or two. Or use the Terminal command above.
- **Still stuck?** [Open an issue](https://github.com/tikacrazy/taskline/issues) on the app's GitHub page with your macOS version and a screenshot of the message.
