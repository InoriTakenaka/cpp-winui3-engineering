# WinUI 3 and XAML

## XAML-101

**Automatic XAML initialization** · Verified with C++/WinRT 3.1.261203.4. Older sample calls do not establish today's requirement.

When the projection calls InitializeComponent after construction, you **MUST NOT** call InitializeComponent inside the constructor.

- Let `window = make<MainWindow>();` complete before reading Content. Use the documented post-construction initializer hook for extra work. Check generated creation code before changing legacy or custom templates. Layout-dependent work may need Loaded.
- **Check** (partially automatable) — Inspect create_and_initialize and launch after a clean build. Check a known element and count initialization side effects.

## UI-101

**Window ownership** · WinUI 3 desktop Window. Check the selected Windows App SDK's lifecycle events.

For every active window, you **MUST** retain an owner through intended use and release window-specific state on final close.

- In App store `window = make<MainWindow>(); window.Activate();` and clear the reference at close. For multiple windows erase the corresponding registry entry. A document controller can own its window. A separate UI thread per window is unnecessary.
- **Check** (partially automatable) — Open A and B, verify dialog roots, close in either order and check retained owners after final close.

## UI-102

**Navigation history** · WinUI 3 Frame navigation in an owning shell, including cached pages.

When a shell offers Back, you **SHOULD** give its Frame and history one coordinator and pass stable navigation data.

- `if (frame.CanGoBack()) frame.GoBack();` Restore a record by ID on return. A panel without history can switch content locally.
- **Check** (partially automatable) — Exercise forward, back and return. Check focus, selection, stale data and handler counts.

## XAML-102

**Live binding** · Check inherited x:DefaultBindMode and the actual template scope.

When a displayed value must change after initial evaluation, you **MUST** choose a mode and update mechanism that propagate the intended changes.

- `Text="{x:Bind Title, Mode=OneWay}"` with a projected Title and Microsoft.UI.Xaml.Data.INotifyPropertyChanged. Store the changed value before raising Title. Explicit refresh can suit a snapshot. Use TwoWay for validated writable properties. Observe collection membership separately from row changes.
- **Check** (partially automatable) — Build generated bindings. Test delayed data, replacements, row edits and invalid input in a real XAML host.

## XAML-103

**Theme resources** · WinUI 3 dictionaries. Confirm resource keys exist in the selected control resources.

For colors that follow appearance changes, you **SHOULD** use semantic resources resolved on theme change and cover contrast modes.

- Use `Foreground="{ThemeResource TextFillColorPrimaryBrush}"` when defined by the chosen resources. Fixed colors for content such as artwork need separate accessible affordances.
- **Check** (partially automatable) — Switch light, dark and contrast themes while open. Inspect focus, disabled and selected states.

## XAML-104

**Accessible interactions** · WinUI 3 desktop and Windows UI Automation. Check actual peer support for custom templates.

For interactive views, you **SHOULD** provide keyboard completion, meaningful names and automation semantics for the operation.

- Use a standard Button with localized text and logical focus order. Supply an automation peer for custom interaction when needed. Equivalent alternate interaction may suffice. Apply any stricter product accessibility obligations separately.
- **Check** (partially automatable) — Complete the flow with keyboard and Narrator. Inspect the automation tree and error announcements.

## XAML-105

**Localization** · WinUI 3 resource lookup and .resw assets for the chosen packaging profile.

When introducing translatable UI, you **SHOULD** use stable resource keys and layouts that permit expansion.

- Pair `<Button x:Uid="SaveButton"/>` with `SaveButton.Content` in Resources.resw. Invariant protocol tokens and internal diagnostics can stay literal.
- **Check** (partially automatable) — Build resources and inspect fallback, long translations, scaling and supported right-to-left layouts.

## XAML-106

**Declarative XAML surfaces and naming** · Native C++20 WinUI 3 surfaces (windows, `ContentDialog`, pages and user controls) authored in Visual Studio / MSBuild.

When creating or extracting a dedicated WinUI 3 UI surface with form or composite layout, you **MUST** define its UI declaratively in a standard 4-file XAML item (`<Name>.xaml`, `<Name>.idl`, `<Name>.xaml.h`, `<Name>.xaml.cpp`) registered in `.vcxproj` and `.vcxproj.filters`, and name it `<Purpose><Kind>` matching its XAML base class (`*Dialog` for `ContentDialog`, `*Window` for `Window`, `*Page` for `Page`), rather than assembling its control tree imperatively in C++.

- Extract a parameter `ContentDialog` as `ReconOptionDialog.{idl,xaml,xaml.h,xaml.cpp}` with layout, styles and controls in `.xaml`, keeping `.xaml.cpp` to data setup, event handlers and validation (with null guards for controls referenced during `InitializeComponent`). Simple single-message alert prompts may stay inline.
- **Check** (partially automatable) — Inspect `.vcxproj` and `.vcxproj.filters` for matching `Page`, `Midl`, `ClInclude` and `ClCompile` entries with `DependentUpon`, verify no imperative multi-control tree remains in code-behind, and confirm MIDL/WinMD/XBF generation succeeds in Debug and Release.
