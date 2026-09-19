# Save Associations

DVModProfiles links Derail Valley save games to DV Mod Manager profiles, so you know which mod setup each save was created with.

## How It Works

With DVModProfiles installed, the save and load menus show a **Mod Profile** row for each save slot. It allows you to select the profile that should be associated with that save game.

### Saving

DVModProfiles records the associated profile name in the save's session data (`GameData`).

### Loading

When you load a save, DVModProfiles compares the save's profile with your active mods:

- **Match**: the save loads normally
- **Mismatch**: a warning popup shows which mods differ. You can continue or cancel

## See Also

- [DVModProfiles Overview](DVModProfiles)
- [Profiles Overview](Profiles)
