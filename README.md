# PS5 & PC Monitor Input Switcher for Windows

**English** · [Русский](README.ru.md) · [Українська](README.uk.md) · [Español](README.es.md) · [العربية](README.ar.md) · [MIT](LICENSE)

Use one monitor for work on your PC and games on your PS5? PS5 Switch changes the video input without making you reach for the monitor buttons. Switch from your keyboard or have the monitor show HDMI automatically when your console comes online.

## Compatibility

**Monitors from any brand** can work if they support input switching over DDC/CI. To switch back to the PC, the monitor must accept commands over DisplayPort while displaying HDMI. Support varies by model.

- The script runs on a Windows PC and controls the primary monitor. Keep the PC on and awake while playing.
- The default setup uses DisplayPort for the PC and HDMI for the PS5 on the same monitor.
- Automatic switching requires the PS5 to respond to pings from the PC on your local network. Keyboard shortcuts work offline.

## First-time setup

Only the PC needs software. Keep your keyboard connected to the PC. For keyboard shortcuts alone, follow steps 1–3 and skip to Installation. For automatic switching, follow steps 4–5 as well.

### 1. Connect both devices to one monitor

Turn off the devices before connecting the cables. Check the labels beside the ports.

~~~text
PC  (DP / DisplayPort) ─── DisplayPort cable ──► Monitor (DP IN)
PS5 (HDMI OUT)         ─── HDMI cable ─────────► Monitor (HDMI 1)
~~~

- If your PC already uses DisplayPort, leave it connected. On a desktop with a dedicated graphics card, use the output on that card.
- Plug the other end of the PS5 cable into the monitor. Remember the HDMI number. If only HDMI 2 is available, you may need to change the input code in the script.
- If the monitor has no DisplayPort or your laptop only has HDMI, this setup will need adjustments. Check your available inputs and DDC/CI support for your connection first.

### 2. Check both pictures before installing anything

1. Turn on the monitor, PC and PS5. Find the button or small joystick under the monitor or on the back.
2. Open **Input / Source** and select **DisplayPort**. You should see the Windows desktop.
3. Select the HDMI port you used for the PS5. You should see the console home screen. If you see “No signal”, check the power, input number and both ends of the cable.
4. Find **DDC/CI** in the monitor menu, often under **System** or **Other Settings**, and set it to **On**. This lets the PC change inputs. If there is no setting, check your model’s manual. It may be enabled permanently.
5. Switch back to DisplayPort. Remember how to do this with the monitor buttons in case the shortcuts fail.

### 3. Select the main display in Windows

Skip this step if you have one monitor. Otherwise, right-click the desktop and choose **Display settings → Identify**. Select the rectangle matching the number on the target screen. Under **Multiple displays**, check **Make this my main display**. If already checked, leave it as is.

### 4. Connect the PC and PS5 to your home network

- **Router.** Use the same home router. The PC can use Ethernet while the PS5 uses Wi-Fi. Avoid guest networks that isolate devices. No port forwarding is needed.
- **Windows.** If your wired connection already works, leave it alone. Otherwise, click the network icon near the clock, select your home Wi-Fi, click **Connect** and enter the password.
- **PS5.** Switch the monitor to HDMI. Use the controller to select the gear at the top right, then **Network → Settings → Set Up Internet Connection**. Select your home Wi-Fi and enter the password, or connect a cable from the router to the console’s LAN port and select the wired connection. [Sony setup guide](https://www.playstation.com/en-us/support/connectivity/internet-connect-playstation/).

### 5. Find the PS5 address and test the connection

1. On PS5, open **Settings → Network → Connection Status → View Connection Status**. Write down the **IPv4 address**, four numbers separated by dots, such as `XXX.XXX.XXX.XXX`. Use your console’s own address. Ignore the DNS, gateway and MAC fields.
2. Leave the PS5 on. Switch the monitor to DisplayPort. In Windows press **Win + R**, type `cmd` and press **Enter**.
3. Type `ping XXX.XXX.XXX.XXX` using your own PS5 address and press **Enter**. Replies showing time and TTL mean the PC can reach the console. If requests time out or the host is unreachable, check the address and home network. Keyboard shortcuts still work without a network connection.

## Installation

To extract a ZIP, press **Win + E**, open Downloads, right-click the ZIP and choose **Extract All**. Choose a folder and click **Extract**. Run the files from the extracted folder.

1. Enable DDC/CI in the monitor’s on-screen menu if the setting is available.
2. Choose an option and extract the ZIP to a permanent folder you can write to, such as Documents.
   - **From GitHub** — [download the source ZIP](https://github.com/mrkorzun/ps5-pc-monitor-input-switcher/archive/refs/heads/main.zip), install [AutoHotkey v2](https://www.autohotkey.com/) and double-click `AutoHotkey64.ahk`.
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

The file `ps5_ip.example.txt` is a template. The script reads only `ps5_ip.txt`. Replace the example address `XXX.XXX.XXX.XXX` in your local copy with the IPv4 address of your PS5. Keep that copy and `log.txt` private.

Show file extensions in File Explorer. In Windows 11 choose **View → Show → File name extensions**. In Windows 10 check **File name extensions** on the **View** tab.

1. Use the IPv4 address from step 5.
2. In the script folder select `ps5_ip.example.txt`, press **Ctrl + C**, then **Ctrl + V**. Select the copy, press **F2**, then **Ctrl + A**, type `ps5_ip.txt` and press **Enter**. Check that the name ends in just one `.txt`.
3. Open the copy in Notepad. Press **Ctrl + A**, type only the PS5 address without the word ping and press **Ctrl + S**. Close Notepad.
4. Right-click the script icon and choose **Reload Script**. To use shortcuts only, rename `ps5_ip.txt` and reload again.

The PC pings the console every 3 seconds. The first reply switches the monitor to the PS5. A missed reply while the PS5 input is active switches it back to the PC. If you return to the PC manually, the script waits for the console to go offline and come back online before switching again.

The script tracks network availability. The console may still respond in rest mode, and a single missed reply during a game can switch you back to the PC.

## Troubleshooting

- **The input stays the same.** Check DDC/CI and connect the monitor directly to your PC. Check `log.txt` for the command result. The log may contain your local IP address.
- **The wrong port appears.** The VCP `0x60` input codes at the top of `AutoHotkey64.ahk` default to `CODE_PC := 15` (DisplayPort) and `CODE_PS5 := 17` (HDMI). Check the port codes for your model, edit them if needed and choose **Reload Script**.
- **You can’t switch back.** Select DisplayPort using the monitor buttons. Some models ignore commands from an inactive input.

## Stop the script and remove it from startup

Choose **Exit** from the script icon menu. Press **Win + R**, enter `shell:startup` and delete `PS5-PC switch.lnk`. The next manual launch recreates the shortcut. If you move the folder, delete the old shortcut before launching from the new location.
