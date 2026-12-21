# Project and build

## Create a native project

**Use** for a new native WinUI 3 solution. Inspect repository defaults, supported OS and CPUs, delivery model, installed Visual Studio workloads, Windows SDK, C++/WinRT and Windows App SDK. Read [build](msbuild.md) BUILD-101, BUILD-102, BUILD-105, BUILD-107, [WinUI](winui3-xaml.md) UI-101 and XAML-101, [tests](testing-and-diagnostics.md) TEST-101.

1. Start from a compatible C++ WinUI desktop template. Confirm it restores, builds and launches before layering features. Preserve its generated entry point, imports and packaging. Confirm C++20 on first-party targets.
2. A sufficient starting layout is one solution, one native EXE with App.xaml, a retained window, paired .xaml.h/.xaml.cpp and required IDL, plus only used resources and native operations. App coordinates activation. Code-behind owns local interaction. Keep computation callable without XAML. Add tests for the first real behavior. See [design](architecture.md) ARCH-101–104 before adding layers.
3. Use an ordinary native test executable for pure logic. Extract a shared native library if real consumers or divergent compilation warrant it. Create a WinRT component only for a genuine projected boundary.

**Finish** with clean restore, intended Debug and Release builds, startup, content, close and process-exit evidence plus a native test where relevant. Identify any untested profiles. Reuse the [release procedure](work-release.md) for installation claims.

## Modify MSBuild or dependencies

**Use** for project items, configuration drift, imports, PCH, compiler flags, NuGet, SDK or library changes. Inspect the actual solution-to-project platform mapping, vcxproj, filters, nearest Directory.Build files, package model, per-file settings, CI and staging. Read [build](msbuild.md) BUILD-101–110 as triggered and [headers](cpp20.md) CPP-104 if relevant.

1. Compare the affected and known-working configurations. For declared XML only, optionally run [Inspect-Project.ps1](../scripts/Inspect-Project.ps1) with an absolute vcxproj path. Read its limitations. Do not infer effective values from a property name or package filename.
2. With trusted inputs and a matching Developer PowerShell, substitute the actual project and platform in `MSBuild.exe App.vcxproj -p:Configuration=Release -p:Platform=x64 -pp:expanded.xml`. Use scratch paths for outputs. Inspect import order, then the **real** CL, link and packaging tasks in a corresponding build with `-bl:build.binlog`. Keep logs private. Check response files and per-file overrides.
3. Change the narrowest owning declaration. Preserve inherited lists and import order. Fix generator inputs and filters together. Never patch generated files. For a dependency justify its cost, compatibility and redistribution. Update version declarations, imports and staged assets together. Use the repository's restore model. For supported packages.config solutions one option is `MSBuild.exe Product.sln -restore -p:RestorePackagesConfig=true` with explicit configuration and platform. Verify native PackageReference support on the actual developer and CI toolchains before switching.

**Finish** when isolated restore and clean and incremental builds agree for affected targets, warnings and generated paths are understood, the intended artifact launches and the diff excludes local output. For an unavailable tool state which check remains open.
