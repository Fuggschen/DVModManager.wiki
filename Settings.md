# Settings Reference

Open the settings dialog with the **⚙** button in the toolbar. Changes apply when you click **Save**.

## Settings Dialog

### Derail Valley Installation

Path to the game folder. **Browse** picks a folder, **Auto** detects it via Steam.

### Storage Folder

Where version archives, downloads, and profiles are kept. See [Moving the Storage Folder](#moving-the-storage-folder).

### General

| Setting | Default | Description |
|---------|---------|-------------|
| Check for updates on startup | On | Runs an update check for all mods when the app starts |
| Archive versions for rollback | On | Saves a copy of a mod before it is updated or uninstalled. See [Version Archive & Rollback](Version-Archive) |
| Max version cache size (GB) | 5 | Oldest archives are deleted once the cache grows past this size |
| Language | English | UI language. See [Localization](Localization) |

### Mod Loader (UMM)

Install method, status, and install/uninstall buttons for the Unity Mod Manager loader. See [Mod Loader (UMM)](Mod-Loader).

### Mono Runtime

Status, **Build** choice, and install/restore buttons for the patched Mono runtime that fixes the "Unexpected mark stack overflow" crash. See [Mono Runtime Patch](Mono-Runtime).

## Moving the Storage Folder

When you pick a new storage folder and click **Save**, DV Mod Manager moves `versions/`, `downloads/`, and `profiles/` to it.

- The new folder must be empty or not exist yet.
- It can't be inside the data that is being moved.
- Files are copied first. The old folders are deleted only after everything was copied. If copying fails, the copied files are removed and the old folder stays in use.
- If some old files can't be deleted, the status bar says so and they stay in the old folder.
- `settings.json` and `logs/` are not moved. They always stay in the [data directory](App-Data).

## settings.json

All settings are stored in `settings.json` in the [data directory](App-Data). You normally don't need to edit it by hand.

| Field | Default | Set in dialog |
|-------|---------|---------------|
| `GamePath` | Auto-detected | Derail Valley Installation |
| `StoragePath` | The data directory | Storage Folder |
| `ActiveProfileName` | `Default` | No, set when a profile is applied |
| `Language` | `en` | Language |
| `AutoCheckUpdatesOnStartup` | `true` | Check for updates on startup |
| `EnableVersionArchiving` | `true` | Archive versions for rollback |
| `MaxCacheSizeBytes` | `5368709120` (5 GB) | Max version cache size (GB) |
| `UmmLoaderMethod` | `Doorstop` (Windows build), `Assembly` (Linux build) | Injection method |
| `MonoRuntimeChannel` | `Standard` | Build (Mono Runtime) |
| `ModGroups` | Empty | No, see [Mod Groups](Mod-Groups) |
| `CollapsedGroupIdsAvailable` / `CollapsedGroupIdsActive` | Empty | No, remembers collapsed groups |

### Safe Saving

`settings.json` is written to a temporary file first and then swapped in, so a crash while saving can't leave a half-written file. If the file can't be read on startup, it is copied to `settings.json.<date>-<time>.bak` before defaults are used.

## See Also

- [App Data & File Locations](App-Data)
- [Mod Loader (UMM)](Mod-Loader)
- [Mono Runtime Patch](Mono-Runtime)
