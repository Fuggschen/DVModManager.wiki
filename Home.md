# DV Mod Manager Wiki

DV Mod Manager is a desktop mod manager for [Derail Valley](https://store.steampowered.com/app/588030/Derail_Valley/) on Steam. It supports Windows and Linux.

## Features

- Installs and updates the Unity Mod Manager loader, no separate UMM installer needed
- Installs a patched Mono runtime that fixes the "Unexpected mark stack overflow" game crash
- Two-panel mod layout: available mods on the left, active mods on the right, with drag-and-drop
- Automatic dependency resolution when activating mods
- Update checking via GitHub Releases and Nexus Mods
- Version archival and rollback
- Save/restore mod configurations as profiles
- Export, share, and import profiles as ZIP modpacks, with a preview to pick which mods to import
- Enable or disable a mod in-game (UMM's own toggle) without starting the game
- Updates itself from the status bar
- Visual mod grouping per panel
- Companion mod (DVModProfiles) for save-game settings associations and Steam Cloud sync of settings and profiles
- English, German, French, and Chinese (TBD) localization

## For Users

- [Installation](Installation)
- [Getting Started](Getting-Started)
- [Mod Loader (UMM)](Mod-Loader)
- [Managing Mods](Managing-Mods)
- [Profiles Overview](Profiles)

## For Mod Developers

DV Mod Manager reads the standard Unity Mod Manager `Info.json` format.

To make DV Mod Manager's update process read your mod correctly, please refer to
the following:

- [Mod Compatibility](Mod-Compatibility)
- [Info.json Reference](Info-json-Reference)
- [Repository & Updates](Repository-Updates)

## For Contributors

- [Development Setup](Development-Setup)
- [Architecture Overview](Architecture)
- [Contributing Guidelines](Contributing)

## System Requirements

| | Windows | Linux |
|---|---------|-------|
| OS | Windows 10+ (x64) | Any modern distro (x64) |
| Runtime | None (self-contained) | None (self-contained) |
| Game | Derail Valley on Steam | Derail Valley on Steam (via Proton) |

## Links

- [GitHub Repository](https://github.com/Fuggschen/DVModManager)
- [Report a Bug](https://github.com/Fuggschen/DVModManager/issues/new?template=bug_report.yml)
- [Request a Feature](https://github.com/Fuggschen/DVModManager/issues/new?template=feature_request.yml)
