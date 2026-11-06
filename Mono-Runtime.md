# Mono Runtime Patch

Derail Valley runs its scripts on the Mono runtime that ships with Unity. This runtime can crash the game with:

```
Unexpected mark stack overflow
```

A patched build of that runtime fixes the crash. DV Mod Manager can install it for you and put the original back.

## When You Need It

Only for game builds made with Unity **2019.4.40f1**. The patched builds are made for that version, and a runtime from another Unity version crashes the game at start. Later Derail Valley versions on Unity 6 already include the fix.

## Runtime Settings

Open **Settings** (⚙) and find the **Mono Runtime** section. It shows:

| Line | Meaning |
| --- | --- |
| Runtime DLL | Which runtime the game loads on its next start (see below) |
| Game Unity version | Unity version of your game, and the version the patch targets |
| Latest patch | Newest patched build for the selected **Build**, or "None in feed" |
| Backup of original | Whether a backup of the original runtime exists |

**Runtime DLL** values:

| Value | Meaning |
| --- | --- |
| Original (Unity) | The unmodified runtime Unity shipped |
| Patched (Build Version) | A patched build that DV Mod Manager downloaded |
| Modified (unknown build) | A changed runtime that DV Mod Manager doesn't recognize |
| Not needed for Unity ... | Your game uses another Unity version. The patch doesn't apply |
| Not found | The game has no `mono-2.0-bdwgc.dll` |

**Build** picks which patched build to install:

- **Standard**: the fix
- **Debug**: the fix plus debug tools for mod developers

Buttons:

- **+ Install patched runtime**: downloads the newest build of the selected **Build** and installs it. Enabled when the game has the original runtime, or a patched build that differs from the latest one
- **Restore original runtime**: puts the backed-up original back. Shown when the runtime is modified

Installing and restoring are locked while Derail Valley is running.

## Backup and Restore

Before installing, the original runtime is saved next to it as `mono-2.0-bdwgc-backup.dll`. Only the unmodified original is ever backed up, so the backup never holds a patched build. A manual install that used the same backup name can be restored too.

Restore only works when the backup is the unmodified original and the game still uses Unity 2019.4.40f1. If no usable backup exists, use **Verify integrity of game files** in Steam instead.

A game update or a Steam file verification also puts the original runtime back. Install the patch again afterwards if you still need it.

## Where the Patch Comes From

Patched builds come from the release feed of [geluk/mono](https://github.com/geluk/mono).

- Downloads are cached in `downloads/mono/<feed id>/<version>/` (`GcRootsFix` for Standard, `GcRootsFixDebug` for Debug) under the [storage folder](App-Data).
- When the feed lists a SHA-256 checksum, the download and the cached file must match it. A file that doesn't match is not installed.

## Credits

- Patched Mono runtime builds by [geluk](https://github.com/geluk/mono)

## See Also

- [Settings Reference](Settings)
- [Mod Loader (UMM)](Mod-Loader)
- [Troubleshooting](Troubleshooting)
