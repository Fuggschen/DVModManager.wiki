# Installation

## Download

Go to the [latest GitHub Release](https://github.com/Fuggschen/DVModManager/releases/latest) and download the archive for your platform:

- `DVModManager-win-x64.zip` (Windows)
- `DVModManager-linux-x64.zip` (Linux)

Each archive holds a single executable.

## Windows

1. Extract the ZIP to a folder of your choice (e.g. `C:\DVModManager\`)
2. Run `DVModManager.exe`
3. If Windows SmartScreen appears, click **More info** then **Run anyway** (the app is not yet code-signed)

## Linux

1. Extract the archive:
   ```bash
   unzip DVModManager-linux-x64.zip
   ```
2. Make the binary executable:
   ```bash
   chmod +x DVModManager
   ```
3. Run:
   ```bash
   ./DVModManager
   ```

## First Launch

On first launch, DV Mod Manager attempts to auto-detect your Derail Valley installation by searching Steam library folders. If detection fails, you can set the path manually in [Settings](Settings).

If the game has no Unity Mod Manager loader yet, DV Mod Manager offers to install it. Mods don't load without it. See [Mod Loader (UMM)](Mod-Loader).

The manager creates its data directory on first run. See [App Data & File Locations](App-Data).

## Updating the Manager

When a new version is available, the version number in the status bar becomes a link.

1. Click the version number
2. Click **Update and Restart**
3. DV Mod Manager downloads the new version, replaces its own executable, and restarts

If the update fails, the current version is kept and you can download the update from the release page instead.

If DV Mod Manager can't write to its own folder (for example a read-only install location), clicking the version opens the release page. Download the new archive and replace the executable by hand.

Versions before 0.1.0 can't update themselves. Install 0.1.0 by hand once.

Settings and profiles are stored separately in the app data directory and are preserved across updates.

## See Also

- [Getting Started](Getting-Started)
