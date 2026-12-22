# BaoLauncher

Unofficial Windows x64 fork of [Americas Launcher](https://github.com/isaac-btw/AmericasLauncher) with Vice Sunset styling and independent binary updates. Unaffiliated with Rockstar Games or Take-Two.

Extract the entire win-x64 ZIP, keep Data next to BaoLauncher.exe and launch it. Updates use this repository’s GitHub Releases. Game files are not included.

The scheduled workflow checks upstream every six hours. To reproduce a release, unpack its upstream-source.zip, check out this repository at the same tag, and run build.ps1 with the extracted source directory, version tag, owner/BaoLauncher and an empty output directory using PowerShell 7 and .NET 8 on Windows.

Launcher code is GPL-2.0-only. The supplied VI artwork is from [4K Wallpapers](https://4kwallpapers.com/black-dark/gta-6-official-logo-13622.html). All trademarks belong to their owners.
