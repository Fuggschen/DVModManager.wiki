# Profiles Overview

## What Profiles Save

A profile records the state of every installed mod:

- **Mod ID** from `Info.json`
- **Version**
- **Source URLs** (`Repository`, `HomePage`) for auto-download when applying

Profiles are JSON files in `<AppData>/DVModManager/profiles/`.

## Creating a Profile

1. Set up your mods however you want
2. Enter a name in the profile selector
3. Click **Save**

If the name already exists, a suffix like "(2)" is appended automatically.

## Applying a Profile

1. Select the profile from the toolbar dropdown, or open **Manage Profiles**
2. Click **Apply**

The manager diffs the target profile against your current mods.
Missing mods are downloaded from GitHub when possible.

## Importing a Profile

Open **Manage Profiles** and click **Import**, or drop a `.json` profile file onto the window. A preview lists every mod in the profile with its state on this machine:

| State | Meaning |
|-------|---------|
| Active | Installed and active |
| Inactive | Installed but inactive |
| Not Installed | Will be downloaded when the profile is applied, if it has a download link |

Untick any mod you don't want, then confirm. Mods that are not installed and have no download link are listed separately. Install those by hand.

If a profile with the same name exists, the imported one gets a suffix instead of replacing it.

## Deleting a Profile

Open **Manage Profiles**, select the profile, click **Delete**. The JSON file is removed; installed mods are not affected.

## Default Profile

A "Default" profile is created on first run. It's a fallback if no profile is created or selected.

## See Also

- [Modpacks](Modpacks)
- [DVModProfiles Overview](DVModProfiles)
