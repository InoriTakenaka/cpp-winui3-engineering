# Architecture

## ARCH-101

**Dependency direction** · Native C++20 modules and translation units inside a desktop app. No framework-specific layout required.

For business logic with a meaningful native input and result, you **SHOULD** keep operations callable without a XAML host and convert at the edge.

- `Plan make_plan(Settings const& settings);` returns an ordinary value. Code-behind renders it. Purely visual behavior belongs in the view. A real WinRT component can expose projected types at its contract.
- **Check** (manual review required) — Follow includes and call sites. Demonstrate a logic test without activation and identify each conversion boundary.

## ARCH-102

**Speculative abstraction** · Native design choice. Independently versioned ABI requirements take precedence.

When proposing an interface, repository, factory or service layer, you **SHOULD NOT** add indirection solely for hypothetical consumers or stylistic symmetry.

- Use a direct load function. Inject one callable when a real test must force a write failure. A second provider, independent ABI, current test failure or shared transaction policy can justify extraction.
- **Check** (manual review required) — Name the actual variation and compare the smallest direct solution against the proposed contract and its tests.

## ARCH-103

**Shared state scope** · Application-level C++ ownership. Framework-managed process infrastructure follows its own lifecycle.

For state used across views, you **SHOULD** make its lifetime and consumers explicit at composition time.

- Let App own Settings and pass a reference to shorter-lived windows or an owned snapshot to a job. Immutable constants and required process-wide facilities can have a single explicit owner.
- **Check** (manual review required) — Trace creation, mutation and teardown. Explain behavior with two views and independent tests.

## ARCH-104

**Observable presentation adapter** · C++/WinRT and WinUI 3 observable bindings, independent of managed MVVM libraries.

For shared or complex view state, you **MAY** extract a projected view model when derived state or validation benefits from a single source.

- Two editors bind CanSave to one observable presentation contract. Focus stays local. Use small code-behind handlers and ordinary C++ state for local interaction.
- **Check** (manual review required) — Show the duplicated behavior removed and test derived notifications across consumers.
