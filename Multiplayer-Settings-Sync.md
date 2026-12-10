# Multiplayer Settings Sync

DVModProfiles treats each multiplayer server as a unique session with its own settings profile. If both the host and client have it installed and the host has settings sync enabled, clients will get the option to have their profile synchronized from the host's.

## First-time Connection Prompt

When you connect to a server for the first time with DVModProfiles enabled, you will get a prompt to choose how your settings should sync:

   * Always sync settings from the host on connect
   * Sync only once, then otherwise remain a locally managed profile
   * Do not sync and only create a locally managed profile

Regardless of your choice, upon disconnecting from the server your original UMM settings will be restored.

Your selection can be updated at any time from the MP server browser or in DVModProfiles' UMM settings.

## Opting Out

Some mods might have settings that the host does not want to share. DVModProfiles makes the opinionated choice to always exclude Multiplayer as its settings contain host-specific information and passwords that should not be shared. The host can opt to exclude any other mods that they may not want clients to receive settings for in the same way via the UMM settings menu.

## See Also

- [Profiles Overview](Profiles)
- [DVModProfiles Overview](DVModProfiles)
