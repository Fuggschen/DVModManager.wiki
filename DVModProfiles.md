# DVModProfiles Overview

DVModProfiles is an in-game companion mod for Derail Valley. It integrates with DV Mod Manager's profile system.

## What It Does

- Adds a "Mod Profile" row to the save menu, showing which profile each save was created with
- Warns when loading a save whose profile differs from the current mods
- Syncs profiles and mod settings via Steam Cloud (optional)
- Captures and restores per-profile UMM mod settings automatically

## Requirements

- Derail Valley (Steam)
- Unity Mod Manager 0.27.2+
- DV Mod Manager (the desktop app manages profiles, DVModProfiles reads them in-game)

## Installation

The easiest way: in the **Active Mods** panel, click the **Companion Mod** button in the panel header. DVModProfiles is installed and activated automatically. Restart the game.

Alternatively, download the mod from the [GitHub release](https://github.com/Fuggschen/DVModManager/releases) and load it via DVMM manually.

## Settings

| Setting | Default | Description |
|---------|---------|-------------|
| Sync profiles through Steam Cloud | On | Syncs profile data via Steam Cloud when available |

## Compatibility

- Client-side only, doesn't affect multiplayer

## See Also

- [Save Associations](https://github.com/Fuggschen/DVModManager/wiki/Save-Associations)
- [Mod Settings Sync](https://github.com/Fuggschen/DVModManager/wiki/Mod-Settings-Sync)
