# BaoLauncher

[Download BaoLauncher for Windows](https://github.com/gccy1998/BaoLauncher/releases/latest)

## Installation

### System requirements

| Component | Requirement |
| --- | --- |
| Operating system | Windows 10 or 11 (64-bit) with Windows Package Manager (WinGet) |
| Graphics | A DirectX 12–compatible graphics card |
| Storage | Several GB of free space for runners and build tools, in addition to the game files |
| Network | An internet connection for initial setup and updates |

### Install BaoLauncher

Download `BaoLauncher-win-x64.zip` from the link above and extract the entire archive to a folder of your choice. Open `BaoLauncher.exe` and keep the `Data` folder in the same directory. The Windows package includes the required .NET runtime.

## First-time setup

### 1. Configure the game files

Install or unpack your copy of the game before installing a runner. The **Game** tab opens an external page in your browser. Complete the game installation separately from BaoLauncher. If you already have a local copy, proceed directly to **Settings**.

Under **Game Folder**, click **Select Game Folder** and select the directory containing the unpacked files. Verify that **Game Executable** points to the correct executable. If the field is empty, click **Find my game**.

### 2. Install a runner

Open **Launch Game** and select a runner, such as Vodka or LARP. Choose **Install** or **Install / Update**, depending on the selected runner. You can install multiple runners and switch between them without repeating the game folder setup.

During installation, BaoLauncher uses WinGet to obtain any required build tools. Windows may prompt you to approve their installation. Monitor the log at the bottom of the page until installation completes.

### 3. Install the required runtimes

Open **Runtime** for the selected runner and install each component marked as missing. Requirements vary by runner. Repeat this check for each additional runner you install.

### 4. Build and launch

If the runner requires a separate build, select **Build** and wait for the log to confirm completion. For prebuilt runners or runners compiled during installation, proceed directly to **Play**.

> **First launch**  
> Initial startup may take longer than subsequent launches. Allow the game to finish loading before selecting **Play** again.
