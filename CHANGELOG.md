# Changelog

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

For more details, please refer to `PackageReleaseNotes.txt` on a per assembly basis in the `.nuget` folder.

> [!NOTE]
> Changelog entries prior to version 8.4.0 was migrated from previous versions of Cuemon.Extensions.AspNetCore.Authentication.AwsSignature4.

## [11.0.1] - 2026-12-14

This is a patch release with no breaking changes: it updates package dependencies, repairs DocFX API examples and adds runnable run actions, migrates the documentation image build to the shared framework-view builder, and adopts the shared verification, release, and assurance workflows.

### Added

- Added runnable `csrun` run-action generation, browser UI integration, and verification scripts under `.docfx/BuildRunActions.ps1`, `.docfx/TestRunActions.ps1`, `.docfx/run-actions.manifest.json`, `.docfx/run-actions.settings.json`, `.docfx/templates/modern/public/main.js`, and `.docfx/templates/modern/public/run-actions.js`,
- Added local DocFX framework-view image and browser regression checks in `.docfx/TestDocfxImage.ps1` alongside responsive wrapping styles in `.docfx/templates/modern/public/main.css`,
- Added shared GitHub Actions workflows for verification (`.github/workflows/verify.yml`), pull requests (`.github/workflows/pr.yml`), prereleases (`.github/workflows/prerelease.yml`), releases (`.github/workflows/release.yml`), deployment (`.github/workflows/deploy.yml`), and post-release assurance (`.github/workflows/assurance.yml`), plus DocFX completion helper scripts in `.github/scripts/resolve-docfx-completion.sh` and `.github/scripts/test-docfx-completion.sh`.

### Changed

- Updated `Codebelt.Extensions.Xunit.App` (13.0.0 to 13.0.1), `Cuemon.AspNetCore.Authentication` (11.0.0 to 11.0.1), `Cuemon.Security.Cryptography` (11.0.0 to 11.0.1), `Microsoft.NET.Test.Sdk` (18.12.0 to 18.13.0), `SonarAnalyzer.CSharp` (10.36.0.15337 to 10.38.0.16364), `xunit.runner.visualstudio` (4.0.1 to 4.0.2), `xunit.v3` (4.0.3 to 4.0.4), and `xunit.v3.runner.console` (4.0.3 to 4.0.4) in `Directory.Packages.props`,
- Configured `xunit.v3.runner.console` with private asset scoping in `test/Codebelt.Extensions.AwsSignature4.Test/Codebelt.Extensions.AwsSignature4.Tests.csproj`,
- Migrated `.docfx/BuildDocfxImage.ps1` and `.docfx/docfx.json` to the shared multi-TFM framework-view `codebeltnet/docfx:2` builder, staging `.docfx/run-actions` and ignoring generated `/.docfx/run-actions/` output in `.gitignore`,
- Updated `.github/workflows/service-update.yml`, `.github/workflows/trigger-downstream.yml`, and `.github/workflows/scorecard.yml` to run on `ubuntu-26.04` with `actions/checkout@v7`, standardized `kebab-case` dispatch inputs with legacy key fallback, pre-dispatch assurance checks, and `ossf/scorecard-action` 2.6.0,
- Updated `.github/CONTRIBUTING.md`, `AGENTS.md`, and `README.md` to document the split workflows, framework-view DocFX build and maintenance rules, `pr.yml` status badge, and Greptile badge.

### Removed

- Removed the legacy `.github/workflows/ci-pipeline.yml` workflow in favor of the split verification, PR, release, deployment, and assurance workflows,
- Removed `.docfx/Dockerfile.docfx` and `.docfx/nginx.conf` following migration to the shared framework-view DocFX builder.

### Fixed

- Fixed API examples in `.docfx/api/namespaces/Codebelt.Extensions.AwsSignature4.md` and the per-type DocFX overwrite files under `.docfx/api/types/`, and updated the `Aws4HmacAuthorizationHeader.Create` XML summary in `src/Codebelt.Extensions.AwsSignature4/Aws4HmacAuthorizationHeader.cs` to match its actual return value and `AWS4-HMAC-SHA256` scheme validation.

## [11.0.0] - 2026-11-12

This is a major release that adds .NET 11 support, drops .NET 9, and updates package, CI, documentation hosting, and release automation.

### Added

- Added .NET 11 library and test targets,
- Added `SonarAnalyzer.CSharp` 10.36.0.15337 to the shared production build configuration.

### Changed

- Updated `Codebelt.Coverlet.MTP` (10.1.0 to 11.0.0), `Codebelt.Extensions.Xunit.App` (12.0.2 to 13.0.0), `Cuemon.AspNetCore.Authentication` and `Cuemon.Security.Cryptography` (10.8.1 to 11.0.0), `Microsoft.NET.Test.Sdk` (18.11.0 to 18.12.0), `Microsoft.Testing.Extensions.HangDump` (2.5.1 to 2.5.3), and `xunit.v3` and `xunit.v3.runner.console` (4.0.2 to 4.0.3),
- Updated CI to use Ubuntu 26.04 and stable SDK provisioning, and split Docker test environments between .NET 10 and .NET 11,
- Updated service-update automation to derive versions from Git tags and recognize dated changelog headings while preserving planned releases,
- Pinned Scorecard workflow actions to commit SHAs,
- Configured fingerprinted documentation assets for immutable caching on successful and 304 responses, no-store on errors, and complete responses without byte ranges,
- Updated package guidance and framework availability documentation for .NET 11 and .NET 10.

### Removed

- Removed the .NET 9 library and test targets; consumers must target .NET 10 or later,
- Removed the repository benchmark prompt from `.github/prompts/benchmark.prompt.md`.

## [10.0.13] - 2026-10-17

This is a patch release that updates dependencies, consolidates agent guidance and revises documentation hosting.

### Added

- Added `nginx.conf` for port 8080, immutable caching of fingerprinted public assets and disabled caching and validators for stable documentation URLs.

### Changed

- Updated `Cuemon.AspNetCore.Authentication`, `Cuemon.Security.Cryptography` from 10.7.1 to 10.8.1,
- Updated `Codebelt.Extensions.Xunit.App` from 12.0.1 to 12.0.2,
- Updated `Microsoft.NET.Test.Sdk` from 18.10.0 to 18.11.0,
- Replaced `Microsoft.Testing.Extensions.CodeCoverage` with `Codebelt.Coverlet.MTP` 10.1.0 and added `Microsoft.Testing.Extensions.HangDump` 2.5.1,
- Updated `xunit.runner.visualstudio` from 4.0.0 to 4.0.1,
- Updated `xunit.v3`, `xunit.v3.runner.console` from 4.0.0 to 4.0.2,
- Consolidated the complete test, benchmark and XML documentation guidance in `AGENTS.md`, preserving examples and path scopes and updating guidance links,
- Configured DocFX for separate member pages, the `templates/ms-style` template and a monthly sitemap; switched documentation containers to `dhi.io/nginx` and the `codebeltnet/docfx:2` builder,
- Updated the contributor test command to use Microsoft Testing Platform `--project` syntax.

## [10.0.12] - 2026-09-12

This is a patch release focused on test infrastructure modernization, repository standards configuration, and dependency updates to align with the Microsoft Testing Platform adoption.

### Added

- Repository standards configuration: `.editorconfig` for code style enforcement and `.gitattributes` for line ending normalization,
- Test runner specification via `global.json` to enforce Microsoft.Testing.Platform across local and CI environments,
- `Microsoft.Testing.Extensions.CodeCoverage` (18.11.2) as the new code coverage provider for xUnit v4,
- Modernized contributing guidelines in `CONTRIBUTING.md` with contemporary Codebelt practices, repository structure clarification, build and test procedures, integration environment setup, and pull request workflow guidance.

### Changed

- Upgraded NuGet packages to latest compatible versions: `Codebelt.Extensions.Xunit.App` (11.2.1 → 12.0.1), `Cuemon.AspNetCore.Authentication` (10.7.0 → 10.7.1), `Cuemon.Security.Cryptography` (10.7.0 → 10.7.1), `Microsoft.NET.Test.Sdk` (18.9.0 → 18.10.0), `MinVer` (7.0.0 → 8.0.0), `xunit.v3` (3.2.2 → 4.0.0), `xunit.v3.runner.console` (3.2.2 → 4.0.0), `xunit.runner.visualstudio` (3.1.5 → 4.0.0),
- Migrated test coverage tooling from coverlet to Microsoft.Testing.Extensions.CodeCoverage for improved xUnit v4 integration and Microsoft Testing Platform alignment.

### Removed

- `coverlet.msbuild` and `coverlet.collector` test coverage dependencies, replaced with `Microsoft.Testing.Extensions.CodeCoverage`.

## [10.0.11] - 2026-08-16

This is a patch release focused on dependency updates and test infrastructure improvements.

### Changed

- Upgraded NuGet packages to latest compatible versions: `Codebelt.Extensions.Xunit.App` (11.1.2 → 11.2.1), `Cuemon.AspNetCore.Authentication` (10.5.5 → 10.7.0), `Cuemon.Security.Cryptography` (10.5.5 → 10.7.0), `Microsoft.NET.Test.Sdk` (18.8.1 → 18.9.0),
- Consolidated Docker Ubuntu test environment into single multi-version image supporting .NET 8, 9, 10, and 11,
- Updated namespace documentation links for better accessibility from published documentation sites.

## [10.0.10] - 2026-07-18

This is a patch release focused on dependency maintenance and tooling updates.

### Changed

- Upgraded NuGet packages to latest compatible versions: `Codebelt.Extensions.Xunit.App` (11.1.1 → 11.1.2), `Cuemon.AspNetCore.Authentication` (10.5.4 → 10.5.5), `Cuemon.Security.Cryptography` (10.5.4 → 10.5.5), `Microsoft.NET.Test.Sdk` (18.7.0 → 18.8.1),
- Updated container base image tag strategy: NGINX version specification (`1.31.2-alpine` → `1.31-alpine`) for improved compatibility.

## [10.0.9] - 2026-06-30

This is a patch release focused on API documentation, CI/CD robustness, and test infrastructure improvements.

### Added

- Per-type DocFX overwrite files for public API types (Aws4HmacAuthorizationHeader, Aws4HmacAuthorizationHeaderBuilder, Aws4HmacFields, DateTimeExtensions),
- Comprehensive DocFX documentation maintenance guidance in AGENTS.md.

### Changed

- Upgraded NuGet packages to latest compatible versions: `Codebelt.Extensions.Xunit.App` (11.1.0 → 11.1.1), `Cuemon.AspNetCore.Authentication` (10.5.3 → 10.5.4), `Cuemon.Security.Cryptography` (10.5.3 → 10.5.4), `Microsoft.NET.Test.Sdk` (18.6.0 → 18.7.0).

### Fixed

- CI deploy job condition now uses always() and explicitly checks success status of all prerequisite jobs to avoid skipped optional jobs suppressing deployment.

## [10.0.8] - 2026-06-05

This is a service update that focuses on package dependencies.

## [10.0.7] - 2026-05-22

This is a service update that focuses on package dependencies.

## [10.0.6] - 2026-04-17

This is a service update that focuses on package dependencies.

## [10.0.5] - 2026-03-24

This is a patch release that modernizes build infrastructure and tooling while keeping dependencies current with compatible package versions.

### Changed

- Upgraded NuGet packages to latest compatible versions: `Codebelt.Extensions.Xunit.App` (11.0.7 → 11.0.8), `Cuemon.AspNetCore.Authentication` (10.4.0 → 10.5.0), `Cuemon.Security.Cryptography` (10.4.0 → 10.5.0),
- Upgraded documentation tooling: DocFX (2.78.4 → 2.78.5),
- Optimized build target: Simplified `PackageReleaseNotes` loading in `Directory.Build.targets` for clearer intent and reduced MSBuild iterations,
- Modernized test environments: Replaced explicit .NET 8 reference with simplified docker image versioning (`net8.0.418-9.0.311-10.0.103` → `9` and `10`), added dedicated .NET 10 test runner,
- Enhanced CI/CD: Added `carter` package detection to automated bump-nuget workflow.

## [10.0.4] - 2026-02-28

This is a service update that focuses on package dependencies.

## [10.0.3] - 2026-02-20

This is a service update that focuses on package dependencies.

## [10.0.2] - 2026-02-15

This is a service update that focuses on package dependencies.

## [10.0.1] - 2026-01-22

This is a service update that focuses on package dependencies.

## [10.0.0] - 2025-11-12

This is a major release that focuses on adapting latest `.NET 10` release (LTS) in exchange for current `.NET 8` (LTS).

> To ensure access to current features, improvements, and security updates, and to keep the codebase clean and easy to maintain, we target only the latest long-term (LTS), short-term (STS) and (where applicable) cross-platform .NET versions.

## [9.0.8] - 2025-10-20

This is a service update that focuses on package dependencies.

## [9.0.7] - 2025-09-15

This is a service update that focuses on package dependencies.

## [9.0.6] - 2025-08-20

This is a service update that focuses on package dependencies.

## [9.0.5] - 2025-07-11

This is a service update that focuses on package dependencies.

## [9.0.4] - 2025-06-16

This is a service update that focuses on package dependencies.

## [9.0.3] - 2025-05-25

This is a service update that focuses on package dependencies.

## [9.0.2] - 2025-04-16

This is a service update that focuses on package dependencies.

## [9.0.1] - 2025-01-31

This is a service update that primarily focuses on package dependencies and minor improvements.

## [9.0.0] - 2024-11-13

This major release is first and foremost focused on ironing out any wrinkles that have been introduced with .NET 9 preview releases so the final release is production ready together with the official launch from Microsoft.

## [8.4.0] - 2024-10-05

## [7.0.0] 2022-11-09

### Added

- Aws4HmacAuthorizationHeader class in the Codebelt.Extensions.AwsSignature4 namespace that provides a representation of a HTTP AWS4-HMAC-SHA256 Authentication header,
- Aws4HmacAuthorizationHeaderBuilder class in the Codebelt.Extensions.AwsSignature4 namespace that provides a way to fluently represent a HTTP AWS4-HMAC-SHA256 Authentication header,
- Aws4HmacFields class in the Codebelt.Extensions.AwsSignature4 namespace that is a collection of constants for Aws4HmacAuthorizationHeaderBuilder and related,
- DateTimeExtensions class in the Codebelt.Extensions.AwsSignature4 namespace that consist of extension methods for the DateTime struct: ToAwsDateString, ToAwsDateTimeString.

[11.0.1]: https://github.com/codebeltnet/aws-signature-v4/compare/v11.0.0...v11.0.1
[11.0.0]: https://github.com/codebeltnet/aws-signature-v4/compare/v10.0.13...v11.0.0
[10.0.13]: https://github.com/codebeltnet/aws-signature-v4/compare/v10.0.12...v10.0.13
[10.0.12]: https://github.com/codebeltnet/aws-signature-v4/compare/v10.0.11...v10.0.12
[10.0.11]: https://github.com/codebeltnet/aws-signature-v4/compare/v10.0.10...v10.0.11
[10.0.10]: https://github.com/codebeltnet/aws-signature-v4/compare/v10.0.9...v10.0.10
[10.0.9]: https://github.com/codebeltnet/aws-signature-v4/compare/v10.0.8...v10.0.9
[10.0.8]: https://github.com/codebeltnet/aws-signature-v4/compare/v10.0.7...v10.0.8
[10.0.7]: https://github.com/codebeltnet/aws-signature-v4/compare/v10.0.6...v10.0.7
[10.0.6]: https://github.com/codebeltnet/aws-signature-v4/compare/v10.0.5...v10.0.6
[10.0.5]: https://github.com/codebeltnet/aws-signature-v4/compare/v10.0.4...v10.0.5
[10.0.4]: https://github.com/codebeltnet/aws-signature-v4/compare/v10.0.3...v10.0.4
[10.0.3]: https://github.com/codebeltnet/aws-signature-v4/compare/v10.0.2...v10.0.3
[10.0.2]: https://github.com/codebeltnet/aws-signature-v4/compare/v10.0.1...v10.0.2
[10.0.1]: https://github.com/codebeltnet/aws-signature-v4/compare/v10.0.0...v10.0.1
[10.0.0]: https://github.com/codebeltnet/aws-signature-v4/compare/v9.0.8...v10.0.0
[9.0.8]: https://github.com/codebeltnet/aws-signature-v4/compare/v9.0.7...v9.0.8
[9.0.7]: https://github.com/codebeltnet/aws-signature-v4/compare/v9.0.6...v9.0.7
[9.0.6]: https://github.com/codebeltnet/aws-signature-v4/compare/v9.0.5...v9.0.6
[9.0.5]: https://github.com/codebeltnet/aws-signature-v4/compare/v9.0.4...v9.0.5
[9.0.4]: https://github.com/codebeltnet/aws-signature-v4/compare/v9.0.3...v9.0.4
[9.0.3]: https://github.com/codebeltnet/aws-signature-v4/compare/v9.0.2...v9.0.3
[9.0.2]: https://github.com/codebeltnet/aws-signature-v4/compare/v9.0.1...v9.0.2
[9.0.1]: https://github.com/codebeltnet/aws-signature-v4/compare/v9.0.0...v9.0.1
[9.0.0]: https://github.com/codebeltnet/aws-signature-v4/compare/v8.4.0...v9.0.0
[8.4.0]: https://github.com/codebeltnet/aws-signature-v4/compare/v7.0.0...v8.4.0
