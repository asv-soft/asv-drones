# Getting Started

Asv.Drones is a modular application built with .NET and Avalonia.

## Download a Release

Prebuilt releases are published on
[GitHub Releases](https://github.com/asv-soft/asv-drones/releases).
Download the latest available build for your platform, or build the desktop application
from source using the steps below.

## Build from Source

The desktop project is the supported entry point for local development.

### Requirements

- .NET 10 SDK.
- Git.
- Windows, macOS, or Linux for desktop development.
- A C# editor or IDE, such as JetBrains Rider or Visual Studio.

The solution also contains Android and iOS projects. Building the entire solution
requires the corresponding .NET workloads and platform tools. Use the desktop
project when those workloads are not installed.

### Clone and Build

Run these commands from the directory where you keep your source repositories:

```bash
git clone https://github.com/asv-soft/asv-drones.git
cd asv-drones
dotnet restore src/Asv.Drones.Desktop/Asv.Drones.Desktop.csproj
dotnet build src/Asv.Drones.Desktop/Asv.Drones.Desktop.csproj --no-restore
```

> If `src/Directory.Build.props` references prerelease `-dev` packages, configure
> the GitHub Packages NuGet source (`https://nuget.pkg.github.com/asv-soft/index.json`)
> authenticated with a GitHub personal access token (`read:packages` scope) before
> running `dotnet restore`.
> {style="note"}

### Run the Desktop Application

From the repository root:

```bash
dotnet run --project src/Asv.Drones.Desktop/Asv.Drones.Desktop.csproj
```

### Build the Launcher

The launcher is a separate project:

```bash
dotnet restore src/Asv.Drones.Launcher/Asv.Drones.Launcher.csproj
dotnet build src/Asv.Drones.Launcher/Asv.Drones.Launcher.csproj --no-restore
```

## Next Steps

- Configure a MAVLink link in [Settings > Connection](settings.md#connections) (serial, TCP, or UDP).
- Open [Flight Mode](flight-mode.md) to monitor vehicles and send commands, or inspect messages in [Traffic Inspector](traffic-inspector.md).
- Manage extensions in [Plugins](plugins.md), including [Working with GBS](working-with-gbs.md).
- For solution architecture, coding style, and contribution checks, see [Development](development.md).
