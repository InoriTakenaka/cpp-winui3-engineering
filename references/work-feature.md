# Existing app and UI

## Add or change behavior

**Use** for a feature, bug fix or modification to an existing component. Inspect the request, visible before/after state, tests, sibling implementation, owners, inputs, callers, public API, metadata and user changes. Read [C++](cpp20.md) CPP-101–104 where relevant, [architecture](architecture.md) ARCH-101–103 and [testing](testing-and-diagnostics.md) TEST-101–102.

1. For a defect reproduce the failure where possible. For a feature identify a concrete acceptance example. Find the smallest existing owner for the change.
2. Keep operations in ordinary C++ where practical. Convert values at actual UI or ABI boundaries. Avoid changing public contracts or persisted data accidentally. When intentionally changing a contract, update affected consumers and test compatibility or migration.
3. Preserve usable state on failure. Follow [boundary work](work-boundaries.md) for subscriptions, suspension or platform calls. If new build items are needed, follow [project changes](work-project.md#modify-msbuild-or-dependencies).

**Finish** when the affected target builds where available and tests cover the requested change, prior behavior and the relevant rejected or failed input. Inspect only the relevant behavior for a trivial edit.

## Add a XAML surface

**Use** for windows, dialogs, pages, controls, navigation, resources or data binding. Inspect matching XAML, x:Class, IDL runtime class and namespace, generated base and initializer, application resources, root, navigation policy and binding context. Read [WinUI](winui3-xaml.md) UI-101–102 and XAML-101–106, [build](msbuild.md) BUILD-102 and BUILD-110, [lifetime](object-lifetime.md) LIFETIME-101 on reactivation.

1. Match the template or a working sibling. Choose a `ContentDialog` (`<Purpose>Dialog`), `Window` (`<Purpose>Window`), `Page` (`<Purpose>Page`) or control matching the actual base class, and define composite UI declaratively in XAML rather than building control trees imperatively in C++ (XAML-106). Preserve the app's existing shell and owner. Keep each window's dialog root and state distinct.
2. Register `Page`, `Midl`, `ClInclude` and `ClCompile` items (with `DependentUpon`) in both `.vcxproj` and `.vcxproj.filters`. Match generator-specific associations and includes. Check whether construction already runs the initializer. Leave generated files alone.
3. Pick binding mode for the actual change path. Test delayed assignments, property notification, mutable collections and edits separately. Keep focus, gestures and navigation hooks local. Introduce a projected presenter only for demonstrated presentation complexity. Scope subscriptions to activity.

**Finish** by checking clean generation and incremental changes where inputs changed. Launch the surface, revisit it, check late data, keyboard and automation names, contrast, scaling and localized text as relevant. Verify one delivery per event and cleanup at close.
