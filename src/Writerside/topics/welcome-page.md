# Welcome to Asv.Drones

## Introduction

**Asv.Drones** is a modular, open-source ground control station for unmanned vehicles
that communicate over MAVLink. It is built with .NET and
[Asv.Avalonia](https://github.com/asv-soft/asv-avalonia), and plugins extend the
application without modifying its core.

![Flight mode with several vehicles](screenshot-flight-many-drones.png)

> You can explore the source code in
> the [Asv.Drones repository](https://github.com/asv-soft/asv-drones).
> {style="info"}

## Quick start

Here are a few ways to begin:

- **Get the application:** download the latest build from
  [GitHub Releases](https://github.com/asv-soft/asv-drones/releases) or follow
  [Getting Started](getting-started.md) to build and run from source.
- **Connect and monitor:** configure a MAVLink link in
  [Connections](settings.md#connections) and monitor vehicles in
  [Flight Mode](flight-mode.md).
- **Extend Asv.Drones:** add capabilities such as ground base station support with
  [Plugins](plugins.md).

## Packages and Ecosystem

The repository publishes the [Asv.Drones](https://www.nuget.org/packages/Asv.Drones)
and [Asv.Drones.Api](https://www.nuget.org/packages/Asv.Drones.Api) NuGet packages.
The application is built on open-source libraries developed by Asv Soft:

| Library | Purpose |
|---|---|
| [Asv.Common](https://github.com/asv-soft/asv-common) | Common types and extensions shared by all Asv-based libraries. See the [documentation](https://asv.me/asv-common/). |
| [Asv.Mavlink](https://github.com/asv-soft/asv-mavlink) | MAVLink communication for .NET. See the [documentation](https://asv.me/asv-mavlink/). |
| [Asv.Gnss](https://github.com/asv-soft/asv-gnss) | GNSS library that parses RTCMv2, RTCMv3, and NMEA, and controls receivers through SBF, ComNav, and UBX protocols. See the [documentation](https://asv.me/asv-gnss/). |
| [Asv.Avalonia](https://github.com/asv-soft/asv-avalonia) | Application framework on top of Avalonia: view model events, undo/redo, themes, dialogs, and modules. See the [documentation](https://asv.me/asv-avalonia/). |

## Getting help and feedback

If you have any questions or run into issues, you can [reach us](contact-information-for-feedback.md).

## Contributions

Contributions are welcome! Feel free to open pull requests and issues in the repository.

> See our [Development](development.md) guide.
> {style="info"}
