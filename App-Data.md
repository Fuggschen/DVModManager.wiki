# App Data & File Locations

## Data Directory

| Platform | Location |
|----------|----------|
| Windows | `%APPDATA%\DVModManager\` |
| Linux | `$XDG_CONFIG_HOME/DVModManager/` (usually `~/.config/DVModManager/`) |

This is the `StoragePath` setting. Change it via Settings if needed.

## Directory Structure

```
DVModManager/
  settings.json
  logs/
    dvmm-YYYY-MM-DD.log
  downloads/
    <ModId>/
      <version>.zip
  versions/
    <ModId>/
      versions.json
      1.0.0.zip
      1.1.0.zip
  profiles/
    Default.json
    MyProfile.json
```

## Log Files

One log file per day: `dvmm-YYYY-MM-DD.log`

```
[HH:mm:ss.fff] [LEVEL] [Category] Message
```

Levels: `Debug`, `Information`, `Warning`, `Error`

## Version Cache

`versions/` stores ZIP archives of previous mod versions. Each mod gets a subdirectory with a `versions.json` manifest and the archived zips. See [Version Archive & Rollback](https://github.com/Fuggschen/DVModManager/wiki/Version-Archive).

## Profile Files

Each profile is a JSON file in `profiles/`. File names are sanitized from the profile name. See [Profiles Overview](https://github.com/Fuggschen/DVModManager/wiki/Profiles).

## See Also

- [Troubleshooting](https://github.com/Fuggschen/DVModManager/wiki/Troubleshooting)
