# Managing Mods

## How Mod State Works

DV Mod Manager uses Derail Valley's standard folder convention:

- `Derail Valley/Mods/` - active mods (loaded by UMM at game start)
- `Derail Valley/Mods.inactive/` - inactive mods (ignored by UMM)

Activating a mod moves its folder from `Mods.inactive` to `Mods`. Deactivating moves it back. No files inside the mod are changed.

## Activating Mods

**Single mod:** Select in the Available panel and click the right arrow.

**Multiple mods:** Check the checkboxes, then click the right arrow.

**Drag and drop:** Drag mods from the Available panel to the Active panel.

**Group activation:** Click a group header to select all mods in the group, then activate.

If a mod has dependencies, they're activated automatically. See [Dependencies](Dependencies).

## Deactivating Mods

Select in the Active panel and click the left arrow, or drag from Active to Available.

Deactivating a mod does **not** deactivate mods that depend on it.

If `Mods.inactive` already holds a leftover folder with the same name, it is kept under a new name instead of being overwritten.

## Enabling and Disabling In-Game

Unity Mod Manager has its own on/off switch per mod, stored in its `Params.xml`. A mod that is switched off there stays in the `Mods` folder but isn't loaded. Such mods show an **OFF IN-GAME** badge in the Active panel.

To change it without starting the game:

1. Select an active mod
2. The detail panel shows **In-game: enabled** or **In-game: disabled**
3. Click **Disable in-game** or **Enable in-game**

This has the same effect as ticking the box in UMM's in-game window. It only works while the game is closed.

## Installing Mods

### From a ZIP

1. Click **Install** (green button between panels), or drag a ZIP onto the window
2. The ZIP is extracted and the mod root is located (looks for `Info.json` at the root or one level deep)
3. If the mod is already installed, the current version is archived first. Files the mod created itself, like its `Settings.xml`, are kept
4. The mod appears in the Available panel (or Active panel if dropped there)

### From a modpack

Importing a ZIP modpack installs all bundled mods and applies the profile. See [Modpacks](Modpacks).

## Updating

Updates are prepared next to the installed version and only swapped in once complete. If an update fails, the old version stays in place. Files the mod created itself, like UMM's `Settings.xml`, are carried over, so your mod settings survive updates.

See [Repository & Updates](Repository-Updates) for where updates come from.

## Uninstalling

1. Select the mod in either panel
2. Click **Uninstall** in the detail panel
3. The current version is archived first (if archiving is enabled)
4. The mod folder is then **deleted**

To keep a mod without loading it, deactivate it instead.

## Safety Lock

All mod operations are disabled while Derail Valley is running. The status bar shows a green indicator. On Linux this also works when the game runs under Proton or Wine.

## External Changes

The `Mods` and `Mods.inactive` folders are watched for changes. If you move or delete mod folders outside the manager, the mod list refreshes automatically.

## See Also

- [Dependencies](Dependencies)
- [Mod Groups](Mod-Groups)
- [Version Archive & Rollback](Version-Archive)
