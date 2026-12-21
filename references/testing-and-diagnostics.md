# Testing and diagnostics

## TEST-101

**Test boundaries** · WinUI 3 runtime-dependent tests require a running XAML host where applicable. Native-only tests can run separately.

When changing observable behavior, you **SHOULD** exercise the smallest environment that actually includes the changed dependency.

- Use native unit tests for values, a temporary store for I/O, a real XAML host for binding and UI Automation for an installed flow. Manual verification with recorded steps can cover unsupported automation scenarios.
- **Check** (partially automatable) — Exercise valid, empty, invalid, delayed and failing inputs as applicable. Confirm a regression case detects the old behavior.

## TEST-102

**Assertions without required effects** · MSVC CRT assert with NDEBUG, independent of the configuration name.

When assertions can be disabled, you **MUST NOT** place required work or input validation solely inside an assertion.

- `winrt::check_hresult(Initialize());` followed by a debug-only invariant check. Debug-only consistency checks are fine. Verify custom assertion macros independently.
- **Check** (partially automatable) — Run with NDEBUG and observe initialization and rejection of invalid input. Inspect expressions for hidden effects.

## DIAG-101

**Failure evidence** · Windows desktop diagnostics. Confirm WER configuration, access and crash-handler compatibility.

When reporting operational or crash failures, you **SHOULD** retain minimal structured context and control access to logs and dumps.

- Log build, correlation ID, operation, phase, elapsed time and HRESULT. Restrict authorized lab captures and symbol storage. Local-only products can offer a reviewed diagnostic export. WER LocalDumps is one collection option.
- **Check** (partially automatable) — Inject a lab failure. Inspect redaction and access. Symbolicate an authorized test dump and check retention policy.

## DIAG-102

**Lifetime regression detection** · MSVC native targets. Check current sanitizer and runtime compatibility before enabling instrumentation.

When ownership, native storage or shutdown changes, you **SHOULD** combine diagnostics with repeated teardown checks.

- Run MSVC /analyze and a supported ASan configuration. Count handles and weak targets after warm-up and quiescence. Use CRT debug heap deltas, counters or debugger snapshots where instrumentation is incompatible.
- **Check** (partially automatable) — Repeat open, work, cancel and close. Investigate growth after settling, retained listeners and missed process exit deadlines.

## TEST-103

**Distribution validation** · Windows App SDK desktop release profiles, including unpackaged applications. Test only the declared support matrix.

When preparing a release, you **SHOULD** test the actual shipping artifact on representative clean targets.

- Install, launch, upgrade with existing data and exercise recovery and removal in disposable environments. For portable deployment verify extraction, replacement and removal. Exercise the supported recovery model.
- **Check** (partially automatable) — Record artifact hash, machine image, prerequisites, first launch, preserved data, rollback or recovery and final exit for every supported profile.
