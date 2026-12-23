# Asv.Drones

[![Asv.Drones NuGet version](https://img.shields.io/nuget/v/Asv.Drones)](https://www.nuget.org/packages/Asv.Drones)
[![Asv.Drones.Api NuGet version](https://img.shields.io/nuget/v/Asv.Drones.Api)](https://www.nuget.org/packages/Asv.Drones.Api)
[![Build and tests](https://github.com/asv-soft/asv-drones/actions/workflows/code-quality.yml/badge.svg?branch=main)](https://github.com/asv-soft/asv-drones/actions/workflows/code-quality.yml)
[![Documentation](https://github.com/asv-soft/asv-drones/actions/workflows/docs-pages.yml/badge.svg?branch=main)](https://asv.me/asv-drones/)
[![GitHub Packages](https://img.shields.io/badge/GitHub-Packages-blue?logo=github)](https://github.com/orgs/asv-soft/packages/nuget/package/Asv.Drones)

![asv-drones](https://github.com/user-attachments/assets/4fa5221e-7ae5-4b6b-98a8-1c1e39b49afb)

Asv.Drones is a modular, open-source ground control station for unmanned vehicles
that communicate over MAVLink. It is built with .NET and
[Asv.Avalonia](https://github.com/asv-soft/asv-avalonia), and plugins extend the
application without modifying its core.

| Flight Mode | Traffic Inspector |
|:---:|:---:|
| ![Vehicle positions, flight telemetry, and commands on the map](src/Writerside/images/screenshot-flight-many-drones.png) | ![MAVLink message rates and the selected message payload](src/Writerside/images/screenshot-traffic-inspector.png) |

**📖 Read the full documentation at [asv.me/asv-drones](https://asv.me/asv-drones/).**

## Quick Start

Download the latest build from [GitHub Releases](https://github.com/asv-soft/asv-drones/releases),
or build from source with the [.NET 10 SDK](https://dotnet.microsoft.com/download/dotnet/10.0):

```bash
git clone https://github.com/asv-soft/asv-drones.git
cd asv-drones
dotnet run --project src/Asv.Drones.Desktop/Asv.Drones.Desktop.csproj
```

See [Getting Started](https://asv.me/asv-drones/getting-started.html) for details.

## Documentation

- [Flight Mode](https://asv.me/asv-drones/flight-mode.html), [Traffic Inspector](https://asv.me/asv-drones/traffic-inspector.html), and [Settings](https://asv.me/asv-drones/settings.html)
- [Plugins](https://asv.me/asv-drones/plugins.html) and [Working with GBS](https://asv.me/asv-drones/working-with-gbs.html)
- [Development](https://asv.me/asv-drones/development.html)

## Packages

Packages are available on NuGet as [Asv.Drones](https://www.nuget.org/packages/Asv.Drones)
and [Asv.Drones.Api](https://www.nuget.org/packages/Asv.Drones.Api), and on GitHub Packages
as [Asv.Drones](https://github.com/orgs/asv-soft/packages/nuget/package/Asv.Drones)
and [Asv.Drones.Api](https://github.com/orgs/asv-soft/packages/nuget/package/Asv.Drones.Api).
GitHub Packages links require a signed-in GitHub account.

## Contact

- [GitHub Issues](https://github.com/asv-soft/asv-drones/issues) for bug reports and feature requests.
- [Telegram](https://t.me/asvsoft) for discussions.
- [me@asv.me](mailto:me@asv.me) for general inquiries and private
  [security reports](https://asv.me/asv-drones/contact-information-for-feedback.html#security).

## License

This project is licensed under the [MIT License](LICENSE).
