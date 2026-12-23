# Development

## Project Structure

The solution is `src/Asv.Drones.slnx`. Shared settings are declared in
`src/Directory.Build.props`.

```
src/
├── Asv.Drones/
│   ├── Core/
│   └── Shell/
├── Asv.Drones.Api/
│   ├── Core/
│   └── Shell/
├── Asv.Drones.Desktop/
├── Asv.Drones.Launcher/
├── Asv.Drones.Android/
└── Asv.Drones.iOS/
```

| Project | Responsibility |
|---|---|
| `Asv.Drones` | Shared application services and user interface. |
| `Asv.Drones.Api` | Public application contracts used by plugins. |
| `Asv.Drones.Desktop` | Desktop application entry point. |
| `Asv.Drones.Launcher` | Separate launcher application. |
| `Asv.Drones.Android` | Android platform project. |
| `Asv.Drones.iOS` | iOS platform project. |

> Only the desktop platform is currently supported.
> {style="note"}

## Versions and Dependencies

`ProductVersion` supplies the application and default NuGet package version.
The API project can use an explicitly supplied `ApiVersion` when packaging.
Asv and Avalonia dependency versions are also defined in `src/Directory.Build.props`.
Restore packages after changing those values.

The repository produces the `Asv.Drones` and `Asv.Drones.Api` NuGet packages.
The release workflows publish packages from version tags; ordinary documentation
builds do not publish NuGet packages or create application releases.

## Validate Desktop Changes

Run from the repository root:

```bash
dotnet restore src/Asv.Drones.Desktop/Asv.Drones.Desktop.csproj
dotnet build src/Asv.Drones.Desktop/Asv.Drones.Desktop.csproj -c Release --no-restore -p:GeneratePackageOnBuild=false
dotnet restore src/Asv.Drones.Launcher/Asv.Drones.Launcher.csproj
dotnet build src/Asv.Drones.Launcher/Asv.Drones.Launcher.csproj -c Release --no-restore -p:GeneratePackageOnBuild=false
```

The `Build and tests` workflow runs desktop and launcher checks on GitHub Actions.
There is currently no automated test project in this repository. Its test discovery
step reports that state explicitly and runs test projects when they are present.
A successful build alone does not verify device communication or user interaction.

## Coding Style

Follow nearby code, the repository analyzers, and `src/.editorconfig`.
Use four spaces for indentation and keep application services, UI, and protocol
concerns separate.

### Formatting with CSharpier

The repository uses [CSharpier](https://csharpier.com/) through
[Husky.Net](https://alirezanet.github.io/Husky.Net/) to check code formatting
in the pre-commit hook. To install the hooks, run from the `src` directory:

```bash
dotnet tool restore
dotnet r husky
```

On Linux and macOS, use `dotnet r husky-unix` instead of `dotnet r husky`.
To format the code manually, run from the repository root:

```bash
dotnet husky run --group prettier
```

### Braces and Naming

- Place opening and closing braces on new lines.
- Use Pascal case for class, method, and property names, with clear English names
  for public types and members.
- Use expression-bodied members for concise one-liners and the null-conditional
  operator (`?.`) for safe member access instead of the null-forgiving operator (`!`).
- Private members usually come before public members. Page and view model identifiers
  are an exception and are placed at the top of the class:

```c#
public const string PageId = "filesBrowser";
public const MaterialIconKind PageIcon = MaterialIconKind.FolderEye;
```

### Comments

- Write comments and XML documentation in English.
- Add XML documentation to public types and members.
- Use code comments to explain intent, constraints, or non-obvious behavior
  rather than repeat the code.

## Contributing

For larger changes, open an [issue](https://github.com/asv-soft/asv-drones/issues)
first to discuss the proposal before investing significant time in development.

### Workflow

1. Fork the repository and create a branch (`feat/<name>`, `fix/<name>`, `docs/<name>`,
   or `hotfix/<version>`):

   ```bash
   git checkout -b feat/my-feature
   ```

2. Commit your changes and push the branch to your fork.
3. Squash your commits into a single commit before opening a pull request:

   ```bash
   git rebase -i main
   git push --force-with-lease
   ```

4. Open a pull request with a clear description and respond to review feedback.
   Approved pull requests are merged into `main`.

### Commit Messages

- Use a prefix (`feat`, `fix`, `docs`, `chore`) to indicate the type of change.
- Start with a verb in the imperative mood and keep the message short.

```bash
# Good
git commit -m "feat: add user authentication feature"

# Bad
git commit -m "Updated stuff"
```

### Licensing

By contributing, you agree that your contributions will be licensed under the
[MIT License](licensing-information.md).

## Documentation

Documentation sources live in `src/Writerside/`:

| Path | Purpose |
|---|---|
| `src/Writerside/topics` | Markdown documentation topics. |
| `src/Writerside/images` | Documentation images. |
| `src/Writerside/asv-drones.tree` | Table of contents and start page. |
| `src/Writerside/writerside.cfg` | Writerside module configuration. |
| `src/Writerside/cfg/buildprofiles.xml` | Website settings: colors, favicon, and footer. |
| `.github/workflows/docs-pages.yml` | Build, validation, and Pages publication. |

Organize topics by section under `src/Writerside/topics/`:

- `Pages/`: one topic per application page (for example `flight-mode.md`,
  `traffic-inspector.md`, and `settings.md`).
- `Plugins/`: the plugin overview (`plugins.md`) and child guides for individual
  plugins (for example `working-with-gbs.md`).
- `About/`: licensing and feedback topics.

Write topics in English, register them in `asv-drones.tree`, link between topics
by Markdown filename (for example `getting-started.md`), and use `c#` for C# code
blocks.

The [Publish documentation workflow](https://github.com/asv-soft/asv-drones/actions/workflows/docs-pages.yml)
reads `ProductVersion` from `src/Directory.Build.props`, builds and validates the
documentation on pull requests, and deploys to GitHub Pages on pushes to `main`
(manual `workflow_dispatch` runs also deploy only from `main`). Open `src/Writerside`
in a Writerside-compatible JetBrains IDE to preview locally, or run the Docker
command from `.github/workflows/docs-pages.yml`; the Writerside CI check is the
final validation gate beyond local preview.
