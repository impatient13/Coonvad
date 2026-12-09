<div align="center">

<img src="coonvad_logo.jpg" alt="Coonvad VPN logo" width="112" />

# Coonvad VPN

A clean, lightweight desktop interface for the Mullvad VPN client.

<br />

[![Python](https://img.shields.io/badge/Python-3.8+-111111?style=flat-square&logo=python&logoColor=white&labelColor=3776AB)](https://www.python.org/downloads/)
[![Platform](https://img.shields.io/badge/Windows-10%20|%2011-111111?style=flat-square&logo=windows11&logoColor=white&labelColor=0078D4)](#requirements)
[![UI](https://img.shields.io/badge/UI-CustomTkinter-111111?style=flat-square&labelColor=D52B1E)](https://github.com/TomSchimansky/CustomTkinter)
[![Status](https://img.shields.io/badge/Status-Active%20development-111111?style=flat-square&labelColor=2EA043)](#roadmap)
[![PRs welcome](https://img.shields.io/badge/PRs-Welcome-111111?style=flat-square&labelColor=8957E5)](#contributing)

<br />

[**Get started**](#installation) &nbsp;·&nbsp; [**Features**](#features) &nbsp;·&nbsp; [**Troubleshooting**](#troubleshooting) &nbsp;·&nbsp; [**Contributing**](#contributing)

<br />

<img src="https://github.com/user-attachments/assets/4fbeb579-65f5-49c5-b029-f397b36a4a48" alt="Coonvad VPN screenshot" width="318" />

</div>

<br />

## About

**Coonvad VPN** is an alternative graphical interface for Mullvad VPN, built with Python and CustomTkinter. It drives the official Mullvad client through its command line (`mullvad.exe`) and does not reimplement any protocol: encryption, routing and privacy protection are still handled entirely by Mullvad.

> [!NOTE]
> This is an independent, unofficial project. It is not affiliated with or endorsed by Mullvad VPN AB.

## Features

| | |
| --- | --- |
| **One-click connection** | The header changes color to show the VPN state at a glance |
| **World map** | Shows the location of the server you are connected to |
| **Location picker** | Choose the exit country and city |
| **Multihop & DAITA** | Configure both directly from the settings |
| **Split tunneling** | Pick the apps that bypass the VPN |
| **Account management** | Account number, time left, connected devices, voucher redemption |
| **System tray** | Keeps the app running in the background |
| **Start with Windows** | Optional, runs silently at login |
| **HiDPI aware** | Scales correctly on high-resolution displays |

## Requirements

| Requirement | Details |
| --- | --- |
| OS | Windows 10 or 11 |
| Python | 3.8 or newer, installed with **Add Python to PATH** checked ([download](https://www.python.org/downloads/)) |
| Mullvad VPN | Official client installed ([download](https://mullvad.net/en/download/vpn)) |
| Mullvad account | [Create one](https://mullvad.net/en/account/create) |

Python dependencies: `customtkinter`, `pillow`, `pystray`.

## Installation

### Quick install

```bash
git clone https://github.com/<your-username>/Coonvad.git
cd Coonvad
```

Then double-click **`install.bat`**. It installs the dependencies and launches the app.

### Manual install

```bash
pip install customtkinter pillow pystray
python coonvad.py
```

## Usage

1. Launch `coonvad.py` (or `install.bat`).
2. Enter your 16-digit Mullvad account number, or create a new account from the login screen.
3. Pick a location and click **Connect**.

If the Mullvad client is not detected automatically, the app asks you to select `mullvad.exe` manually. It is usually located at `C:\Program Files\Mullvad VPN\resources\mullvad.exe`.

To start the app directly in the background:

```bash
pythonw coonvad.py --background
```

## Configuration

Settings are stored in `%APPDATA%\Coonvad\config.json` and can be changed from **Settings › User interface**.

| Option | Description |
| --- | --- |
| Minimize to system tray on close | Closing the window keeps the app running in the background |
| Show login page at every launch | Logs the account out each time the app starts |
| Launch at Windows startup | Starts the app with your session, in the background |

## Project structure

```text
Coonvad/
├── coonvad.py          # Application (UI and logic)
├── coonvad_logo.jpg    # Logo
├── world.geo.json      # World map data
├── fonts/              # Open Sans (Regular, SemiBold, Bold)
├── install.bat         # Installs dependencies and launches the app
└── README.md
```

## Troubleshooting

<details>
<summary><b>"Python not found" when running <code>install.bat</code></b></summary>
<br />

Reinstall Python with **Add Python to PATH** checked, then run the script again.

</details>

<details>
<summary><b>The app asks me to select <code>mullvad.exe</code></b></summary>
<br />

The Mullvad client was not detected. Make sure it is installed, or point the app to it with the **Choose mullvad.exe** button.

</details>

<details>
<summary><b>No tray icon</b></summary>
<br />

Install `pystray`: `pip install pystray`.

</details>

<details>
<summary><b>"Your account has expired"</b></summary>
<br />

Add time from the **Account** page of the app or on the Mullvad website.

</details>

## Roadmap

- [ ] Standalone `.exe` build (PyInstaller)
- [ ] Linux and macOS support
- [ ] Dark theme
- [ ] Additional languages

## Contributing

Contributions are welcome.

1. Fork the repository
2. Create a branch: `git checkout -b feature/my-feature`
3. Commit your changes: `git commit -m "Add my feature"`
4. Push the branch: `git push origin feature/my-feature`
5. Open a pull request

When reporting a bug, please include your Windows version, your Python version and the steps to reproduce it.

## Disclaimer & license

This project is an unofficial restyle inspired by Mullvad VPN. All trademarks and original code rights belong to their respective owners. The software is provided "as is", without warranty of any kind.

[Open Sans](https://fonts.google.com/specimen/Open+Sans) is distributed under the SIL Open Font License.

> Add a `LICENSE` file at the root of the repository to define the license of the code (for example MIT).
