# PS5 Switch for Windows

[Русский](README.md) · **English**

Use one monitor for work on your PC and games on your PS5? PS5 Switch changes the video input without making you reach for the monitor buttons. Switch from your keyboard or have the monitor show HDMI automatically when your console comes online.

## Compatibility

**Monitors from any brand** can work if they support input switching over DDC/CI. To switch back to the PC, the monitor must accept commands over DisplayPort while displaying HDMI. Support varies by model.

- The script runs on a Windows PC and controls the primary monitor. Keep the PC on and awake while playing.
- The default setup uses DisplayPort for the PC and HDMI for the PS5 on the same monitor.
- Automatic switching requires the PS5 to respond to pings from the PC on your local network. Keyboard shortcuts work offline.

## Installation

1. Enable DDC/CI in the monitor’s on-screen menu if the setting is available.
2. Choose an option and extract the ZIP to a permanent folder you can write to, such as Documents.
   - **From GitHub** — [download the source ZIP](https://github.com/mrkorzun/ps5-switch/archive/refs/heads/main.zip), install [AutoHotkey v2](https://www.autohotkey.com/) and double-click `AutoHotkey64.ahk`.
   - **If you have the portable ZIP for 64-bit Windows** — run `AutoHotkey64.exe` from the extracted folder. Keep `AutoHotkey64.ahk` beside it.
3. Look for the script icon in the Windows notification area near the clock. The first launch also adds a Windows startup shortcut.

## Switch with your PC keyboard

| Shortcut | Action |
| --- | --- |
| **Ctrl + Alt + P** | Show the PS5 |
| **Ctrl + Alt + O** | Return to the PC (letter O) |
| **Esc** | Return to the PC when the script detects the PS5 input |

Turn on your PS5 and try switching both ways before setting up automatic switching.

## Automatic switching

1. Find the console’s IPv4 address in the PS5 network settings. You can reserve the address on your router to keep it stable.
2. Copy `ps5_ip.example.txt` to `ps5_ip.txt` beside the script. Replace the contents of the copy with the console’s address on a single line and save it.
3. Right-click the script icon and choose **Reload Script**. To use shortcuts only, rename `ps5_ip.txt` and reload again.

The PC pings the console every 3 seconds. The first reply switches the monitor to the PS5. A missed reply while the PS5 input is active switches it back to the PC. If you return to the PC manually, the script waits for the console to go offline and come back online before switching again.

The script tracks network availability. The console may still respond in rest mode, and a single missed reply during a game can switch you back to the PC.

## Troubleshooting

- **The input stays the same.** Check DDC/CI and connect the monitor directly to your PC. Check `log.txt` for the command result. The log may contain your local IP address.
- **The wrong port appears.** The VCP `0x60` input codes at the top of `AutoHotkey64.ahk` default to `CODE_PC := 15` (DisplayPort) and `CODE_PS5 := 17` (HDMI). Check the port codes for your model, edit them if needed and choose **Reload Script**.
- **You can’t switch back.** Select DisplayPort using the monitor buttons. Some models ignore commands from an inactive input.

## Stop the script and remove it from startup

Choose **Exit** from the script icon menu. Press **Win + R**, enter `shell:startup` and delete `PS5-PC switch.lnk`. The next manual launch recreates the shortcut. If you move the folder, delete the old shortcut before launching from the new location.
