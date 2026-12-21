# C++ WinUI 3 Engineering

An agent skill for developing, troubleshooting, reviewing, and releasing **native C++20 WinUI 3 desktop apps** built with **C++/WinRT**, **Windows App SDK**, **native XAML**, **Visual Studio**, and **MSBuild** (including Win32 integration and supporting C++ projects).

## What's Inside

```text
cpp-winui3-engineering/
├── SKILL.md                  # Entry point, task routes, and mandatory risk scan
├── agents/
│   └── openai.yaml           # Agent display metadata and default prompt
├── references/
│   ├── work-project.md       # Workflow: new solutions, toolchain, dependencies, MSBuild
│   ├── work-feature.md       # Workflow: existing features, XAML windows, pages, controls, bindings
│   ├── work-boundaries.md    # Workflow: C++/WinRT, event lifetime, timers, async, Win32/COM
│   ├── work-maintenance.md   # Workflow: refactors, diff reviews, stutter/perf investigations
│   ├── work-release.md       # Workflow: preparing, packaging, and verifying Releases
│   ├── cpp20.md              # Native C++20 rules (e.g. CPP-101)
│   ├── cpp-winrt.md          # C++/WinRT projection rules (WINRT-101–105)
│   ├── winui3-xaml.md        # WinUI 3 & XAML rules (XAML-101, UI-101, XAML-102, XAML-106)
│   ├── object-lifetime.md    # Subscriptions, suspended inputs/receivers, timers (LIFETIME-101–104)
│   ├── threading-and-async.md# UI thread access, waits, races, shutdown (THREAD-101–105, 107)
│   ├── win32-interop.md      # HWND, handles, errors, subclassing, callbacks, DPI (WIN32-101–107)
│   ├── msbuild.md            # Language mode, codegen, dependencies, runtime (BUILD-101, 102, 105, 107)
│   ├── testing-and-diagnostics.md # Verification and assertions (TEST-102)
│   ├── architecture.md       # Design proportionality and boundaries
│   └── performance.md        # Performance investigation guidance
└── scripts/
    └── Inspect-Project.ps1   # Read-only XML inspector for local .vcxproj files
```

## Scope

- **In scope:** Native C++20 WinUI 3 desktop apps using C++/WinRT, Windows App SDK, native XAML, Visual Studio/MSBuild, Win32 interop, and supporting C++ projects.
- **Out of scope by default:** C# WPF, MAUI, web apps, unrelated libraries, and standalone CLI tools.

## How It Works

1. **Task routing:** Start with `SKILL.md`, pick the single workflow matching your request (`work-project.md`, `work-feature.md`, `work-boundaries.md`, `work-maintenance.md`, or `work-release.md`), and follow it.
2. **Mandatory risk scan:** Before editing and again on the final diff, check every applicable `MUST` / `MUST NOT` rule from the `references/*.md` guides matching the surfaces you touched.
3. **Proportional design:** Preserve the build system, authored/generated boundary, and valid repository conventions; avoid unnecessary abstractions, migrations, or speculative branches.
4. **Risk-matched verification:** Build affected native targets where feasible, run relevant tests, and clearly distinguish compiled, runtime-observed, and manually inferred results.

## Helper Script: `Inspect-Project.ps1`

A read-only PowerShell 5.1+ script that extracts MSBuild declarations from a local `.vcxproj` file as JSON **without** restoring, evaluating imports, or building:

```powershell
& .\scripts\Inspect-Project.ps1 -Project '.\App.vcxproj'
```

- **Exit codes:** `0` = declarations read, `2` = invalid input, `3` = file or XML could not be read.
- **Note:** Output can contain local paths; use only with trusted local `.vcxproj` files. Because imports, `Choose` logic, and property expansions are not evaluated, verify missing or conflicting declarations against the evaluated build.

## Installation

Clone this repository into your agent's skills directory (or symlink/junction it so updates stay in sync).

### Antigravity (global)

```powershell
git clone https://github.com/InoriTakenaka/cpp-winui3-engineering.git "$env:USERPROFILE\.gemini\config\skills\cpp-winui3-engineering"
```

Or link an existing clone with an NTFS directory junction:

```powershell
New-Item -ItemType Junction `
  -Path "$env:USERPROFILE\.gemini\config\skills\cpp-winui3-engineering" `
  -Target "D:\Repository\PetToolsReference\cpp-winui3-engineering"
```

### Project-local

Clone or copy the folder into `<project-root>/.agents/skills/cpp-winui3-engineering/`.

## License

Licensed under the [MIT License](LICENSE).
