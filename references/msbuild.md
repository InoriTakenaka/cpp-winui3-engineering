# MSBuild and deployment

## BUILD-101

**Language mode** · C++20 is the explicit scope of this standard. MSVC examples target native vcxproj.

For every in-scope native compilation, you **MUST** select the project's C++20 baseline in every supported configuration.

- Set `<LanguageStandard>stdcpp20</LanguageStandard>` and inspect the cl invocation. Separately maintained third-party builds follow their own contracts. Verify binary compatibility at the boundary.
- **Check** (fully automatable) — For each evaluated first-party compile command check the effective /std:c++20 switch including response files. Fail skipped configurations. Check _MSVC_LANG as a lower-bound probe.

## BUILD-102

**Generator inputs** · The association example worked with Windows App SDK 2.7.2 and Microsoft.Windows.CppWinRT 3.1.261203.4. Verify the chosen template.

When changing XAML, MIDL or projection items, you **MUST** declare all required inputs and associations so clean and incremental builds produce working activation.

- Use Page for MainWindow.xaml, Midl for MainWindow.idl and the working template's DependentUpon associations. Preserve required generated includes. Alternate generator layouts are acceptable when both regeneration paths work. No single metadata item was isolated as universally necessary.
- **Check** (partially automatable) — Build in a fresh tree, change IDL then XAML independently and verify generated activation, binding and actual launch.

## BUILD-103

**Import precedence** · Native Visual Studio/MSBuild. Check package-relative order against the chosen vcxproj template.

When sharing MSBuild properties, you **SHOULD** preserve evaluated import order and inherited lists.

- Use early defaults in Directory.Build.props and named checks in .targets. Preserve inherited lists such as `%(AdditionalIncludeDirectories)`. Keep settings local for a single target. Use separate workspaces for fixed generated paths.
- **Check** (partially automatable) — Compare /pp output with actual command lines in binary logs. Build each affected project directly.

## BUILD-104

**Precompiled headers** · MSVC /Yc and /Yu with matching flags and compatible language mode.

When preprocessing cost is material, you **MAY** use a PCH for stable shared headers.

- Create pch.h through pch.cpp and use matching settings in consumers. Small native libraries may compile directly. Retain required template includes.
- **Check** (partially automatable) — Time clean and incremental builds and compile standalone public-header tests.

## BUILD-105

**Dependency resolution** · MSBuild 16.5+ for packages.config restore via this flag. VS 18.11 notes call native PackageReference experimental. Verify later versions separately.

When a build depends on NuGet packages or external native libraries, you **MUST** provide compatible, restorable inputs and required build imports for each target.

- Track versions and feeds. For supported packages.config solutions use `MSBuild.exe Product.sln -restore -p:RestorePackagesConfig=true` with verified paths. A controlled offline feed or validated native PackageReference path is acceptable. Check toolchain support first.
- **Check** (partially automatable) — Restore in isolation. Compare resolved versions, architecture, compiler and CRT compatibility, imports and staged runtime assets.

## BUILD-106

**Warning baseline** · MSVC first-party compilation. Check diagnostics on toolset upgrades.

For first-party MSVC targets, you **SHOULD** enable actionable diagnostics and review new warnings across configurations.

- Use `/W4`, evaluate `/permissive-` and isolate justified vendor suppressions. Adopt a measured ratchet for older code or an equivalent stricter profile.
- **Check** (partially automatable) — Compare actual warning switches and diagnostics against the accepted baseline in Debug and Release.

## BUILD-107

**Runtime availability** · Check identity, external-location packaging, Main and Singleton requirements per selected release.

When using Windows App SDK functionality, you **MUST** resolve the runtime by the selected deployment model before first use.

- For unpackaged framework-dependent launch provision the runtime and verify bootstrap auto-initialization. For full MSIX declare the Framework dependency. Manual bootstrap must be paired with shutdown after consumers. Self-contained apps need app-local activation and separate checks for feature-specific dependencies.
- **Check** (partially automatable) — Inspect the effective initializer and manifest. Test launch on a clean system with missing and supported prerequisites.

## BUILD-108

**Release provenance** · The selected Visual Studio, Windows SDK and Windows App SDK release profile.

For a distributed build, you **SHOULD** record the supported target matrix and preserve inputs and artifact identity for each build.

- Archive revision, toolchain, SDK, resolved packages, CRT, platform, hashes, runtime model and matching private PDBs. Managed build services may supply equivalent manifests. Byte-for-byte determinism requires a separate comparison.
- **Check** (partially automatable) — Rebuild in a second workspace. Compare inputs and unexplained differences. Resolve a test stack with archived symbols.

## BUILD-109

**Output isolation** · MSBuild, MIDL, XAML and projection generators. Evaluate actual output paths, including tool-specific defaults.

When configurations or projects can build concurrently, you **SHOULD** separate incompatible intermediate and generated outputs.

- Partition `obj` by project, platform and configuration. Check generator-specific paths independently. Use isolated workspaces when a generator requires a fixed layout.
- **Check** (partially automatable) — Compare evaluated paths and run concurrent configurations from clean workspaces. Inspect generated inputs for cross-contamination.

## BUILD-110

**IDE file membership** · Visual Studio C++ project systems using vcxproj.filters.

When adding or moving authored project items, you **SHOULD** keep filters consistent with actual project items.

- Add `<ClCompile Include="Plan.cpp"/>` to the project and map that same path in its filters file. If no filters are used, validate build items and IDE visibility directly.
- **Check** (partially automatable) — Compare paths and item types in project XML and filters. Verify compilation in the binary log.
