---
name: cpp-winui3-engineering
description: Develop, troubleshoot, review or release native C++20 WinUI 3 desktop apps using C++/WinRT, Windows App SDK, native XAML, Visual Studio and MSBuild. Includes Win32 integration and supporting C++ projects in those apps. Skip C# WPF, MAUI, web apps, unrelated libraries and standalone CLI tools.
---

# Native WinUI 3 engineering

Use for requests like “add a settings page to this native WinUI app” or “review callbacks in our Windows App SDK C++ project.” Establish the stack from the request or neighboring project files. A .vcxproj, Windows target or XAML file alone is insufficient. In mixed solutions limit this guidance to the native app and relevant dependencies.

## Start with the change

1. Follow higher-priority instructions and permissions. Read applicable repository instructions. Honor explicit user requirements within those constraints. Keep valid project conventions ahead of skill preferences. For an actual technical conflict explain the failure mechanism and implement a compatible option within scope, or propose one if a decision is required. Distinguish the requested C++20 baseline from platform requirements. Flag an incompatible legacy target without silently migrating it.
2. Identify the actual root, user edits, solution mappings, relevant projects, imports and dependency versions. Inspect nearby implementations, callers, owners, threads and tests. Identify the smallest change and a check that could detect failure. For a trivial edit, keep this local.
3. Read the single workflow section that matches the requested action. Add another only for a distinct action, such as changing build inputs while adding a page. For review, start with the review section and go directly to rules for the observed risks. Use the table before editing and again on the diff. Read applicable headings from `## ID` to the next level-two heading. Resolve links from this skill directory. No script runs automatically.

## Task routes

| Intent | Workflow |
|---|---|
| New solution, native toolchain, dependency or MSBuild change | [Project and build](references/work-project.md) |
| Existing component, feature, XAML window, page, control or binding | [Feature and UI](references/work-feature.md) |
| C++/WinRT, event lifetime, timers, background operations, Win32 or COM | [Callbacks and interop](references/work-boundaries.md) |
| Refactor, review uncommitted changes or investigate stutter | [Maintenance](references/work-maintenance.md) |
| Prepare, package or verify a Release | [Release](references/work-release.md) |

## Mandatory risk scan

Workflow IDs are starting points. Check **every applicable** MUST and MUST NOT below, including unchanged consumers of a changed contract. Match triggers to the actual change before opening files. For example, a timer-only review needs subscription and timer rules plus late-delivery checks, without loading every UI or performance topic. Ranges are inclusive. SHOULD and SHOULD NOT guide defaults with reasoned exceptions. MAY is optional.

| Surface | Required IDs by trigger |
|---|---|
| [Native C++](references/cpp20.md) | CPP-101 for borrowed storage |
| [Projection](references/cpp-winrt.md) | WINRT-101–105 for factories, COM transfer, ABI, apartments and async consumers |
| [WinUI and XAML](references/winui3-xaml.md) | XAML-101 for initialization, UI-101 for window ownership, XAML-102 for live data, XAML-106 for declarative XAML surfaces and naming |
| [Lifetime](references/object-lifetime.md) | LIFETIME-101–104 for subscriptions, suspended inputs and receivers, timers |
| [Scheduling](references/threading-and-async.md) | THREAD-101–105 and THREAD-107 for UI access, failed posts, obsolete results, waits, races and shutdown |
| [Win32](references/win32-interop.md) | WIN32-101–107 for HWND, handles, errors, subclassing, callbacks and DPI |
| [Build](references/msbuild.md) | BUILD-101 for language mode, BUILD-102 for generation, BUILD-105 for dependency resolution, BUILD-107 for runtime availability |
| [Tests and diagnostics](references/testing-and-diagnostics.md) | TEST-102 for required effects in assertions |

## Keep the design proportional

Preserve the build system, authored/generated boundary and existing architecture. Prefer owned values, clear control flow, standard controls and direct calls. Avoid unrelated cleanup, hypothetical failure branches and migrations. Before adding interfaces, base classes, wrappers, factories, managers, services, DI containers, event buses, globals, singletons, projects, dependencies, workers or polling, identify the current problem, why a simpler option falls short, the expected benefit and the maintenance or runtime cost. Keep useful existing abstractions. Consult [architecture](references/architecture.md) and [performance](references/performance.md) when those decisions arise.

## Finish

Inspect the final diff for unintended edits, lifetime, thread affinity, error paths, resource release and excess complexity. Match verification to risk. Build affected native targets where feasible and run relevant tests explicitly. Check activation after generation changes and failure, cancellation and close after deferred work. A review request stays read-only unless edits are requested. Report the result, actual checks and configurations, unverified behavior and remaining risks. Distinguish a compile, a runtime observation and a manual inference. A source scan cannot establish lifetime safety.
