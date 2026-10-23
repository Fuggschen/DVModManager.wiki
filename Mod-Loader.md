# Mod Loader (UMM)

Derail Valley mods are loaded by [Unity Mod Manager](https://github.com/newman55/unity-mod-manager) (UMM). DV Mod Manager can install, update, and remove that loader for you, so you don't need to run UMM's own installer.

## First Launch

If the game path is set and no loader is installed, DV Mod Manager asks:

> To use mods, you need to install the Mod Loader (UMM) first. Continue?

Confirm to install it. You can also do this later from Settings.

## Loader Settings

Open **Settings** (⚙) and find the **Mod Loader (UMM)** section. It shows:

| Line | Meaning |
| --- | --- |
| Installed | Whether a loader is present in the game folder |
| Installed Version | Version of the installed loader |
| Latest Version | Newest version on UMM's update feed |
| Install Method | Injection method the installed loader uses |

Buttons:

- **+ Install UMM Loader**: shown when no loader is installed
- **↑ Update UMM Loader**: shown when a newer version is available
- **✓ UMM Loader v...**: the loader is installed and up to date
- **✕ Uninstall UMM Loader**: removes the loader. Mods stop loading until it is reinstalled

Installing and uninstalling are locked while Derail Valley is running.

## Injection Method

The loader needs a way into the game at startup. Pick one under **Injection method**. The choice is saved as soon as you click install.

| Method | What it changes in the game folder | Default for |
| --- | --- | --- |
| Doorstop | Adds `winhttp.dll` and `doorstop_config.ini` next to the game executable | Windows |
| Assembly | Patches the game's entry assembly in `DerailValley_Data/Managed/`. A `.original_` backup is kept and restored on uninstall | Linux |

Both methods follow UMM's own installer, including its file layout and backup naming. The loader files themselves go to `DerailValley_Data/Managed/UnityModManager/`.

## Where the Loader Comes From

The loader package is downloaded on demand from UMM's official update feed. DV Mod Manager does not directly package any code from UMM.

- Downloaded packages are cached in `downloads/umm/` under the [storage folder](App-Data), so a reinstall works offline once cached.
- Before installing, the package is checked for the full set of UMM files. Patch-only packages are rejected.
- Nothing from the package is run during the check.

### Manual Package

If the download fails (for example when offline with an empty cache), DV Mod Manager asks you to pick a UMM package `.zip` you downloaded yourself.

## Credits

- [UnityModManager is used under the MIT license, Copyright (C) 2018 newman55](https://github.com/newman55/unity-mod-manager?tab=MIT-1-ov-file)
- [UnityDoorstop is used under LGPL-2.1, Copyright (C) 1991, 1999 Free Software Foundation, Inc.](https://github.com/NeighTools/UnityDoorstop?tab=LGPL-2.1-1-ov-file)

## See Also

- [Settings Reference](Settings)
- [Mod Compatibility](Mod-Compatibility)
- [Troubleshooting](Troubleshooting)
