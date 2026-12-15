# Opening Tika Crazy apps on your Mac

**English** · [Tiếng Việt](install-mac-apps.vi.md)

This guide covers [Taskline](https://github.com/tikacrazy/taskline), [Menuline](https://github.com/tikacrazy/menuline), [Crispline](https://github.com/tikacrazy/crispline) and [Clipline](https://github.com/tikacrazy/clipline). They are free, open source, and not notarized by Apple (notarization needs a paid Apple developer account). So macOS asks you to confirm two things that it doesn't ask for App Store apps:

1. That you want to open the app at all, the **first time only**.
2. For some apps, **Accessibility** access, so the app can work with other apps' windows or keys.

| App | Open Anyway (first launch) | Accessibility | Other |
|---|---|---|---|
| Taskline | Yes | **Needed** to list and control windows | Asks to control Finder only when you choose Empty Trash |
| Clipline | Yes | Optional: lets it paste for you (press ⌘V) | — |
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

**What it's used for.** Taskline reads window titles and positions, and focuses, minimizes or closes the window you click. Clipline only presses ⌘V for you after you choose an item. Neither app reads what you type or sends anything anywhere. You can turn the switch off at any time: Taskline then shows nothing, and Clipline copies the item so you can press ⌘V yourself.

## 3. Other messages you may see

- **"Background Items Added"**: shown when an app turns on Launch at Login. This is expected. You can turn it off in the app's Settings or under **System Settings → General → Login Items**.
- **"Taskline" wants access to control "Finder"**: only when you choose **Empty Trash** in Taskline. Click **Allow** to empty the Trash from the taskbar.

## Something isn't working?

- **The app is on, but Taskline shows no windows** (or Clipline doesn't paste): in **Privacy & Security → Accessibility**, select the app, click **−** to remove it, then add it again with **+** and turn it on. Quit and reopen the app.
- **Open Anyway isn't there**: double-click the app again, then look again within a minute or two. Or use the Terminal command above.
- **Still stuck?** [Open an issue](https://github.com/tikacrazy/taskline/issues) on the app's GitHub page with your macOS version and a screenshot of the message.
