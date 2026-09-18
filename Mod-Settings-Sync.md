# Mod Settings Sync

DVModProfiles captures and restores per-profile mod settings, so switching profiles also switches each mod's configuration.

## What Are Mod Settings

Many UMM mods store their config in `Settings.xml` files within their mod folder (keybindings, feature toggles, gameplay parameters, etc.). Normally these are global. Changing them affects all profiles. DVModProfiles makes them per-profile.

## Auto-Capture

When you switch profiles, DVModProfiles saves the current `Settings.xml` content for each active mod under the outgoing profile name.

## Restoration

When a profile is applied, saved `Settings.xml` content is restored for each mod. If a mod has no saved settings for that profile, its current settings are left alone.

## Steam Cloud

If Steam Cloud Sync is enabled, per-profile settings are synced across machines with the profile data.

## See Also

- [Profiles Overview](https://github.com/Fuggschen/DVModManager/wiki/Profiles)
- [DVModProfiles Overview](https://github.com/Fuggschen/DVModManager/wiki/DVModProfiles)
