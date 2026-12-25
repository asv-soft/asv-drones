# Plugins

Plugins extend Asv.Drones without modifying its core. Plugin support is provided by
the [Asv.Avalonia plugins module](https://asv.me/asv-avalonia/plugins-module.html).

## How Plugins Are Loaded

- Plugins are installed into the `plugins` directory.
- Plugin assemblies use the `Asv.Drones.Plugin.` name prefix.
- Plugins are built against the [Asv.Drones.Api](https://www.nuget.org/packages/Asv.Drones.Api)
  package, which contains the public application contracts.

Plugin loading is configured in `src/Asv.Drones.Desktop/Program.cs`
(`RegisterModulePlugins`) and the `Plugins` section of
`src/Asv.Drones.Desktop/appsettings.json`.

## Managing Plugins

Open **Settings > Plugins** in the application:

- **Installed Plugins** lists the plugins that are currently installed.
- **Plugins Market** finds and installs plugins from the configured sources.
- **Plugins Sources** manages the package sources used by the market.

## Available Plugins

- [Asv.Drones.Gbs](https://github.com/asv-soft/asv-drones-gbs) adds ground base
  station support. See [Working with GBS](working-with-gbs.md).
