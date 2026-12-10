# DVModProfiles Overview

DVModProfiles is an in-game companion mod for Derail Valley. It integrates with DV Mod Manager's profile system.

## What It Does

- Adds a "Mod Profile" row to the save menu, allowing you to select which profile should be associated with that save game
- Warns when loading a save whose profile differs from the current active profile
- Syncs profiles and mod settings via Steam Cloud by default (can be disabled in the mod's settings)
- Captures and restores per-profile UMM mod settings when you load the save file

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
| Sync profiles through Steam Cloud | On | Syncs profile/settings data via Steam Cloud when available |

## Compatibility

- Client-side only, with an [optional multiplayer integration for synchronization](Multiplayer-Settings-Sync)

## See Also

- [Save Associations](Save-Associations)
- [Mod Settings Sync](Mod-Settings-Sync)
- [Multiplayer Settings Sync](Multiplayer-Settings-Sync)
