# Development Setup

## Prerequisites

- [.NET 8 SDK](https://dotnet.microsoft.com/download/dotnet/8.0) (the app targets `net8.0`)
- A .NET SDK that reads `.slnx` solution files (9.0.200 or newer) if you build the solution. CI uses the 10.0 SDK next to the 8.0 runtime
- Git

## Clone

```bash
git clone https://github.com/Fuggschen/DVModManager.git
cd DVModManager
```

## Build & Run

```bash
cd DVModManager
dotnet restore
dotnet publish
```
>[!Warning]
> Do not use `dotnet run`!
>
> This will cause specific functions like Drag & Drop to not work. Always do a `dotnet publish` and run the generated executable for all features to work

Build only:

```bash
dotnet build DVModManager.slnx
```


Output: `DVModManager/bin/Release/net8.0/<rid>/publish/`

The publish output is a single executable. Builds for `linux-x64` (or any build on Linux without a runtime identifier) define `LOADER_DEFAULT_ASSEMBLY`, which makes Assembly the default [loader injection method](Mod-Loader#injection-method). Windows builds default to Doorstop.

## Tests

Tests live in `DVModManager.Tests` (xUnit) and are part of `DVModManager.slnx`:

```bash
dotnet test DVModManager.slnx
```

CI runs them on Windows and Linux for pushes to `main` and `beta` and for pull requests, and posts the results as a check.

## Building DVModProfiles

DVModProfiles targets .NET Framework 4.8 and needs references to Derail Valley's game assemblies:

1. Have Derail Valley with UMM installed
2. Create `DVModProfiles/Directory.Build.targets`:
   ```xml
   <Project>
     <PropertyGroup>
       <ReferencePath>PATH_TO_DERAIL_VALLEY/DerailValley_Data/Managed</ReferencePath>
     </PropertyGroup>
   </Project>
   ```
3. Build:
   ```bash
   cd DVModProfiles
   dotnet build DVModProfiles.slnx
   ```

See `DVModProfiles/README.md` for packaging and debug deploy scripts.

## Project Structure

```
DVModManager/
  DVModManager.slnx          Solution (desktop app + tests)
  DVModManager/
    DVModManager.csproj       Project file (net8.0)
    Program.cs                Entry point
    App.axaml / .cs           DI setup, app lifecycle
    Models/                   Data models
    Services/                 Service interfaces + implementations
    ViewModels/               MVVM view models
    Views/                    Avalonia XAML views
    Converters/               XAML value converters
    Helpers/                  Utility classes (incl. UMM loader install helpers)
    Resources/                Localization CSV
    Assets/                   Application icon
  DVModManager.Tests/         xUnit tests, mirrors the app's folders

DVModProfiles/
  DVModProfiles.slnx          Separate solution
  DVModProfiles.csproj        Project file (net48)
  Main.cs                     UMM mod entry point
  Profiles/                   Profile reading, sync, settings
  UI/                         In-game UI (IMGUI)
```

## IDE Setup

Any IDE with .NET 8 support works:

- **Visual Studio 2022**: open `DVModManager.slnx`
- **JetBrains Rider**: open `DVModManager.slnx`
- **VS Code**: install the C# Dev Kit extension

## See Also

- [Architecture Overview](Architecture)
- [Contributing Guidelines](Contributing)
