# Alpha 1.1.2_01 Modpack — Installer Repository

Public payload repository for the **Alpha 1.1.2_01** modpack (Minecraft **1.20.1 Forge**), containing everything the modpack needs to run: `mods/`, `config/`, `defaultconfigs/`, `local/` and `options.txt`.

> **WARNING:** The target instance **must be a 1.20.1 Forge instance**.

## Download the installer

Go to the [Releases](../../releases/latest) page and download **`Alpha11201Modpack-Installer.bat`**.

## What the installer does

1. Lets you choose the installation language: **English**, **Polski** or **Русский**.
2. Lets you choose your launcher: **Minecraft Launcher (official)**, **TLauncher**, **GDLauncher**, **SKLauncher** or **PrismLauncher**.
3. Asks for the path of the instance folder to install into.
4. Shows a prominent warning that the instance must be a **1.20.1 Forge** instance and an **Information** popup explaining that mods, configs, settings and other files will be affected, that backups will be created first, and that closing the installer mid-operation can corrupt files.
5. Runs a **10-second countdown**, after which you must type exactly:

   ```
   I agree and understand the dangers
   ```

6. Asks you to **Press any key to Install**.
7. Downloads all files with a **progress bar** and displays the **currently downloaded encoded filename** exactly as stored in this repository (base64url, never decrypted in the UI).
8. **Backs up** every existing folder/file it is going to affect (`mods`, `config`, `defaultconfigs`, `local`, `options.txt`) into `%APPDATA%\Alpha11201Installer\backup_<timestamp>\`.
9. Installs the modpack, verifying the size and SHA-256 hash of every file against `manifest.json`.

On the **second launch**, the installer remembers your language, launcher and instance, shows the saved choices and asks you to **Press any key to Uninstall**. It then removes the installed files and restores the backup (and deletes the state file, so the next launch is a fresh install again).

Installer state is stored in `%APPDATA%\Alpha11201Installer\state.json`.

> Closing or interrupting the installer while it is running can corrupt files. The installer uses a temporary staging folder and verifies every file before touching the instance, but do not close the window during download, backup or installation.

## Repository layout

- `Alpha11201Modpack-Installer.bat` — Windows installer (also attached to GitHub Releases).
- `manifest.json` — list of payload entries. Each entry has:
  - `n` — base64url-encoded relative target path (e.g. `mods/<name>.jar`),
  - `s` — exact file size in bytes,
  - `h` — SHA-256 of the complete file,
  - `p` / `ps` — payload part filenames (base64url) and their byte sizes.
- `files/` — payload parts. Filenames are **base64url-encoded** relative paths. Files larger than 64 MiB are stored in multiple parts named `base64url("<relative path>|partN")`.

Base64url is standard base64 with `+` → `-`, `/` → `_` and no `=` padding (so every name is a valid flat filename on Windows, Linux and GitHub).

## Manifest / encoding example

```python
import base64

def decode(name: str) -> str:
    pad = "=" * (-len(name) % 4)
    return base64.urlsafe_b64decode(name + pad).decode("utf-8")
```

## Requirements

- Windows 10/11 with Windows PowerShell 5.1 (built in).
- An internet connection (the installer downloads the payload from this repository's `main` branch).
- An existing **1.20.1 Forge** instance folder. The installer does not install Forge itself.
