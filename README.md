# Jean OS — ASUS X541U Edition

Build profile tailored to the ASUS X541U laptop: Intel Core i3-5005U (x86-64), 4 GB RAM and 500 GB HDD.

This is a 64-bit Debian Live USB source project, not a compiled or hardware-tested ISO. It uses Debian 13 (Trixie), Openbox, Chromium, zram and a Jean OS start page with ChatGPT, Claude and Gemini as equal primary AI services.

## Build
GitHub Actions workflow: **Build Jean OS ASUS X541U ISO**. Run it from Actions. The expected artifact is `jean-os-asus-x541u-iso`, containing `live-image-amd64.hybrid.iso`.

## USB
Use a USB drive of at least 16 GB (32 GB recommended for persistence). Writing the ISO erases the selected USB drive. Boot from the ASUS one-time Boot Menu and test the Live session first. This project does not install to or format the internal disk.

## Persistence and security
Optional persistence uses an ext4 partition labelled `persistence` with `persistence.conf` containing `/home`. It is not encrypted by default; saved sessions and files may be readable by someone with physical access. Do not store sensitive data on an unencrypted USB.

## Browser and apps
The start page links to ChatGPT, Claude, Gemini, Gmail, WhatsApp Web, Microsoft 365, Teams, Google Drive, Calendar, YouTube and Qwant. Each service needs its own login. The AI services remain separate web apps and accounts. Chromium supports Chrome Web Store extensions.

## 4 GB RAM profile
XFCE and zram reduce memory pressure. Avoid opening all AI services at once. A SATA SSD upgrade is recommended for faster boot and startup.

## Windows compatibility
Jean OS is Linux and does not provide complete Windows 11 application compatibility. Wine/Bottles may run selected apps only. For Windows-only software, retain Windows or use a properly licensed Windows VM with adequate resources.

## Local build
On Debian/Ubuntu x86-64 install `live-build debootstrap squashfs-tools xorriso curl ca-certificates`, then run `sudo lb clean --purge`, `sudo sh auto/config` and `sudo lb build`. The explicit `sh auto/config` call selects the Debian 13 (Trixie) profile. The build uses the current Debian 13 security suite (`trixie-security`) for the builder and installed Live system. Expected output: `live-image-amd64.hybrid.iso`.

## Troubleshooting
Try the UEFI USB entry. If Secure Boot blocks startup, test with Secure Boot temporarily disabled. If Wi-Fi is missing, use Ethernet/USB tethering and identify the wireless chipset before adding firmware. Always test Live mode before changing the internal disk.

## Kiosk mode (start page = the whole OS)

After boot, tty1 logs in automatically as `jean` (systemd getty override) and
`~/.bash_profile` runs `startx /usr/local/bin/jean-os-session`. No display manager.
Logs: `~/.jean-os-x.log` and `~/.jean-os-session.log`. There is no desktop, panel or icons:
Openbox runs only the Jean OS start page, full screen, in a Chromium app window
(served on this computer only at http://127.0.0.1:7777 by `jean-os-server`).
Every web service opens in a normal Chromium window (tabs, address bar, Jean OS
blue theme, Jean OS page on new tabs and on Home) above the start page;
closing it returns to the start page. If the start page itself is closed,
it reopens automatically.

| Shortcut | Action |
|---|---|
| Ctrl+Alt+W | Wi-Fi (nmtui) |
| Ctrl+Alt+H or Super+D | Back to the start page |
| Alt+F4 | Close the current window |
| Alt+Tab | Switch windows |
| Ctrl+Alt+Del / power key | Shut down / restart |
| Ctrl+Alt+T | Terminal |
| Ctrl+Alt+F | File manager |
| Ctrl+Alt+V | Video downloader |

## Start page sections

- **Acasă** — AI assistants, work apps, web search.
- **Proiecte** — a to-do / in progress / done board (saved in the browser), CSV export for Excel, AI project-plan prompt, links to Planner, Teams and Excel online.
- **Vânzări retail** — sales, receipts, traffic, gross margin and target; calculates average basket, conversion, margin and target achievement, simulates basket/conversion growth, and sends the figures to Claude, ChatGPT or Gemini with ready-made retail prompts.
- **Descărcare video** — paste a link; `jean-os-video` runs the latest yt-dlp (downloaded at build time, self-updating in `~/.local/bin`) with ffmpeg and saves MP4 or MP3 to `~/Downloads/Video`. Only download videos you have the right to save.

The page talks to the system through `jeanos://` links (`wifi`, `power`, `files`, `video`), handled by `/usr/local/bin/jean-os-open`, which only runs those fixed actions.
