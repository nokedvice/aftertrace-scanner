# Aftertrace SS scanner

Checksums and a verification script for the program that players run when a FiveM or Minecraft server asks them for a PC check with Aftertrace SS. This page also describes what the program reads and what it sends.

[Magyar leírás](README.hu.md)

## What it does

1. You enter the PIN you got from the server. The program shows what it will look at.
2. Nothing on your PC is read until you accept.
3. It looks for traces of cheats, then sends one report to the server that asked for the check. While it runs, it only sends the name of the current step and the progress.
4. At the end, the "View the data that was sent" button opens the full report. You can save it to a file.
5. It exits. It does not install itself, does not start with Windows and does not stay in the background.

**It reads:** which programs ran, were deleted or were renamed; crash reports, the program lists of the firewall, Defender and the graphics card, and which programs and archives were opened; what starts with Windows; file names and types on the drives, and the content of programs, scripts and archives when searching for known cheats; the game's own files, mods, texture packs and logs; the memory of the running game; Windows settings, devices, drivers and event logs; macros in mouse software; whether a VPN program is present; Steam and Discord account IDs and names, the Rockstar account ID, and the name used in the game; visits to known cheat sites in the browser history.

**The report contains** the findings, not your files. Your Windows username is replaced with `user1`. Hardware IDs are only sent as salted hashes. A screenshot is taken only if the server asked for it, and the program tells you before you accept.

**It never sends** passwords, tokens, messages, browser history other than matches with known cheat sites, or your files.

**It does not change your PC.** The one thing it writes is a temporary copy of the browser history database, which it deletes right after reading. A report is saved only if you save it yourself.

## Check the program you downloaded

The panel adds its own address and the window language to the end of the file, so the checksum of the whole file is different for every server. This script skips that part, prints it, and compares the rest with the published [checksum](SHA256SUMS). It does not run the program:

```
powershell -ExecutionPolicy Bypass -File verify.ps1 C:\path\to\atrace.exe
```

## Why the source code is not here

It would show cheat makers what to avoid, and anyone could copy the program. The detection rules arrive from the server after you enter the PIN and stay in memory. They are search terms: they decide which matches are included in the report, but they cannot make the program run anything.

## Rights

The program is not open source, all rights reserved. You may use and share `verify.ps1` freely.

Found a security problem? Please report it under **Security**, **Report a vulnerability**, not in a public issue.

Aftertrace SS is an independent service. It is not affiliated with or endorsed by FiveM, Cfx.re, Rockstar Games, Mojang or Microsoft.
