# Troubleshooting

## Mods Not Showing Up

- Check the folder structure: `Mods/MyMod/Info.json` (Info.json directly in the mod folder)
- Click **Refresh** to force a re-scan

## Mods Don't Load In-Game

- Open **Settings** and check the **Mod Loader (UMM)** section. If no loader is installed, click **+ Install UMM Loader**. See [Mod Loader (UMM)](Mod-Loader)
- Check for an **OFF IN-GAME** badge on the mod. It is disabled in UMM. Select it and click **Enable in-game**

## UMM Loader Install Fails

- Close Derail Valley first. Installing is locked while the game runs
- Without internet and without a cached package, DV Mod Manager asks for a UMM package `.zip`. Download one from the [Unity Mod Manager](https://github.com/newman55/unity-mod-manager) project and select it
- Details are in the log file

## Game Crashes With "Unexpected mark stack overflow"

This is a bug in the Mono runtime of Unity 2019.4.40f1. Install the patched runtime from **Settings** > **Mono Runtime**. See [Mono Runtime Patch](Mono-Runtime).

If the crash comes back after a game update or a Steam file verification, the original runtime was put back. Install the patch again.

## Update Check Failures

- **Invalid version**: `Version` in Info.json must be a valid `System.Version` (e.g. `1.0.0`). Strings like `"beta"` won't parse.
- **Wrong URL**: `Repository` must point to a valid GitHub `repository.json` URL or `HomePage` to a valid Nexus Mods URL.

## Profile Apply Fails

- **Missing mods**: if a mod isn't installed and has no `Repository` URL, it can't be auto-downloaded. Install it manually first.
- **Version mismatch, no archive**: if the required version isn't cached and there's no repository URL, rollback is skipped.

## Self-Update Doesn't Work

- If clicking the version only opens the release page, DV Mod Manager can't write to its own folder. Move it to a folder you own, or update by hand
- If the update fails, the current version is kept. Download the new release by hand

## Settings Were Reset

If `settings.json` couldn't be read, DV Mod Manager starts with defaults and keeps a copy named `settings.json.<date>-<time>.bak` in the [data directory](App-Data). Compare it with the new file to recover your values.

## Log Files

| Platform | Location |
|----------|----------|
| Windows | `%APPDATA%\DVModManager\logs\dvmm-YYYY-MM-DD.log` |
| Linux | `~/.config/DVModManager/logs/dvmm-YYYY-MM-DD.log` |

Look for `Error` and `Warning` entries around the time the issue happened.

## Still Stuck?

- [Open a bug report](https://github.com/Fuggschen/DVModManager/issues/new?template=bug_report.yml) with your log file
- Check the [FAQ](FAQ)
