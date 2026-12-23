<h1 align="center">Hi, I'm Tika Crazy 👋</h1>
<p align="center">Building small, useful, open-source tools — fast, with AI as my pair programmer.</p>

<p align="center">
  <img src="https://komarev.com/ghpvc/?username=tikacrazy&style=flat-square&color=blue" alt="profile views" />
</p>

## 🚀 What I do

- 🛠️ Ship **free, open-source mini projects** built with vibe coding (AI-assisted)
- 🎯 Each project solves one concrete problem and has a live demo
- 🇻🇳 Many tools are made for Vietnamese users & developers
- 🤝 Issues, ideas and PRs are welcome on any repo

## 📦 Featured projects

| Project | Description | Get it |
|---|---|---|
| [**Taskline**](https://github.com/tikacrazy/taskline) ![latest version](https://img.shields.io/github/v/release/tikacrazy/taskline?style=flat-square&label=&color=4F46E5) | A Windows-style taskbar for macOS: one button per window, Start menu with app search, a ⌥⇥ window switcher with thumbnails, live previews, auto-hide. Event-driven, under 1% CPU when idle | [🌐 Website](https://tikacrazy.github.io/taskline/) · [⬇️ Download](https://github.com/tikacrazy/taskline/releases/latest) |
| [**Menuline**](https://github.com/tikacrazy/menuline) ![latest version](https://img.shields.io/github/v/release/tikacrazy/menuline?style=flat-square&label=&color=0EA5E9) | Hide the menu bar icons you don't need: one click or ⌃⌥M, show on hover, an "always hidden" section, notch warning. No permissions | [🌐 Website](https://tikacrazy.github.io/menuline/) · [⬇️ Download](https://github.com/tikacrazy/menuline/releases/latest) |
| [**Crispline**](https://github.com/tikacrazy/crispline) ![latest version](https://img.shields.io/github/v/release/tikacrazy/crispline?style=flat-square&label=&color=2563EB) | Sharp HiDPI text and brightness control for external displays on Apple Silicon Macs: any "looks like" size, brightness and contrast sliders, ⌃⌥⌘↑/↓ shortcuts | [🌐 Website](https://tikacrazy.github.io/crispline/) · [⬇️ Download](https://github.com/tikacrazy/crispline/releases/latest) |
| [**Clipline**](https://github.com/tikacrazy/clipline) ![latest version](https://img.shields.io/github/v/release/tikacrazy/clipline?style=flat-square&label=&color=10B981) | Clipboard history for your Mac: text, images and files, ⌃⌥V to search and paste, pins, password managers skipped, everything stays on your Mac | [🌐 Website](https://tikacrazy.github.io/clipline/) · [⬇️ Download](https://github.com/tikacrazy/clipline/releases/latest) |
| [**Shotline**](https://github.com/tikacrazy/shotline) ![latest version](https://img.shields.io/github/v/release/tikacrazy/shotline?style=flat-square&label=&color=8B5CF6) | Screenshots without the cloud: select an area or window, add arrows, boxes and pixelate, copy, save or pin it, and grab text (Vietnamese too) with ⌥⌘T | [🌐 Website](https://tikacrazy.github.io/shotline/) · [⬇️ Download](https://github.com/tikacrazy/shotline/releases/latest) |
| [**Fanline**](https://github.com/tikacrazy/fanline) ![latest version](https://img.shields.io/github/v/release/tikacrazy/fanline?style=flat-square&label=&color=EA580C) | Temperatures and fan control in your Mac menu bar: CPU, GPU, SSD & fan RPM, 3 display styles, custom fan curves, 100°C fail-safe. No password needed to monitor | [🌐 Website](https://tikacrazy.github.io/fanline/) · [⬇️ Download](https://github.com/tikacrazy/fanline/releases/latest) |
| [**Pulseline**](https://github.com/tikacrazy/pulseline) ![latest version](https://img.shields.io/github/v/release/tikacrazy/pulseline?style=flat-square&label=&color=E11D48) | CPU, GPU, RAM, network, disk, battery & top resource-hungry apps in your Mac menu bar with safe Quit. Zero permissions, no root helper | [🌐 Website](https://tikacrazy.github.io/pulseline/) · [⬇️ Download](https://github.com/tikacrazy/pulseline/releases/latest) |
| [**Speedline**](https://github.com/tikacrazy/speedline) ![latest version](https://img.shields.io/github/v/release/tikacrazy/speedline?style=flat-square&label=&color=F59E0B) | A Chrome extension that plays every video at your speed: remembers each site, S/D/R keyboard shortcuts, keeps your speed when a site resets it, post dates on Facebook Reels | [🌐 Website](https://tikacrazy.github.io/speedline/) · [⬇️ Download](https://github.com/tikacrazy/speedline/releases/latest) |
| [**Telegram Video Downloader**](https://github.com/tikacrazy/telegram-downloader) | Native macOS app (AppKit + Telethon) to download videos from public, private & restricted Telegram channels: parallel 4–8× chunks, controlled concurrency, batch scan by latest/ID range, queue backup, AirDrop to iPhone. No browser, no open ports | [📦 Source](https://github.com/tikacrazy/telegram-downloader) |

👋 **New here?** The [getting started guide](help/getting-started.md) ([Tiếng Việt](help/getting-started.vi.md)) shows how to install the apps, what to do first in each one, all the shortcuts, and how to remove them.

⚡ **Install all of Tika Crazy's Mac apps at once** (or update them later) with one line in Terminal:

```bash
curl -fsSL https://raw.githubusercontent.com/tikacrazy/tikacrazy/main/install.sh | bash
```

It downloads the latest release of each app from GitHub into Applications, and needs no password. To pick only some apps, add their names: `… | bash -s -- clipline shotline`. You can [read the script](install.sh) first.

🍺 They are also on Homebrew:

```bash
brew tap tikacrazy/tap && brew trust tikacrazy/tap
brew install --cask taskline menuline crispline clipline shotline fanline pulseline
```

🔓 First time opening one of the Mac apps? macOS asks you to confirm it once, Taskline (and Clipline, to paste for you) needs Accessibility access, and Shotline needs Screen Recording (optional in Taskline, for window thumbnails). The [step-by-step guide](help/install-mac-apps.md) ([Tiếng Việt](help/install-mac-apps.vi.md)) walks you through it.

<!-- Thêm dự án mới vào bảng trên mỗi khi ra mắt -->

## 🧰 Tech I use

![Go](https://img.shields.io/badge/Go-00ADD8?style=flat-square&logo=go&logoColor=white)
![Objective-C](https://img.shields.io/badge/Objective--C-438EFF?style=flat-square&logo=apple&logoColor=white)
![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E?style=flat-square&logo=javascript&logoColor=black)
![TypeScript](https://img.shields.io/badge/TypeScript-3178C6?style=flat-square&logo=typescript&logoColor=white)
![Vue](https://img.shields.io/badge/Vue-4FC08D?style=flat-square&logo=vuedotjs&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-2496ED?style=flat-square&logo=docker&logoColor=white)
![Claude](https://img.shields.io/badge/AI%20pair%20programmer-Claude-D97757?style=flat-square)

## 📊 Stats

<p>
  <img height="160" src="https://github-readme-stats.vercel.app/api?username=tikacrazy&show_icons=true&hide_border=true&cache_seconds=21600" alt="GitHub stats" />
  <img height="160" src="https://github-readme-stats.vercel.app/api/top-langs/?username=tikacrazy&layout=compact&hide_border=true&cache_seconds=21600" alt="Top languages" />
</p>

## ⭐ Support my work

All my projects are free and open source. If one of them saves you time:

- ⭐ Star the repo: it's free and helps others find it
- 🐛 Report bugs or suggest features in the repo's issues
- 📣 Share it with someone who might find it useful
