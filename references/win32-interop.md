# Win32 interop

## WIN32-101

**WinUI HWND ownership** · WinUI 3 IWindowNative. The direct Window.AppWindow property depends on SDK availability.

For native APIs requiring a window owner, you **MUST** obtain the intended live window's handle, check acquisition and treat it as borrowed.

- `HWND h{}; winrt::check_hresult(window.as<IWindowNative>()->get_WindowHandle(&h));` for immediate use. Include microsoft.ui.xaml.window.h. Prefer Window.AppWindow for supported operations on versions that expose it.
- **Check** (partially automatable) — Invoke an owned dialog in each of two windows and recreate one. Confirm the dialog uses the live owner.

## WIN32-102

**Native resource contracts** · Win32 API-specific sentinels and resource types. The example covers file enumeration.

When acquiring Windows resources, you **MUST** check the documented failure sentinel and pair each owned success with its exact release API.

- For FindFirstFileW test against INVALID_HANDLE_VALUE and give successful results an owner that invokes FindClose. Borrowed resources remain with their owner. Use an existing wrapper only if its traits match.
- **Check** (partially automatable) — Test invalid paths, early exits and repeated success. Confirm stable handle counts and the correct release operation.

## WIN32-103

**Native error preservation** · Win32 APIs that explicitly document GetLastError. Check the function's success and failure semantics.

When a failure is reported using a last-error value, you **MUST** capture the thread's last error before another potentially modifying call.

- On documented failure use `auto code = ::GetLastError();` before cleanup or logging. For direct status returns inspect that value. Do not infer failure from stale last error.
- **Check** (partially automatable) — Induce a known failure and check the preserved code after logging and cleanup.

## WIN32-104

**Subclass lifetime** · Win32 common-controls helper subclassing on the window thread.

When installing a common-controls window subclass, you **MUST** install and remove on the owning thread and keep callback state valid through the final in-flight call.

- Check SetWindowSubclass success. Remove the same procedure and ID during teardown and delay state destruction until callbacks return. Avoid a subclass if AppWindow or an existing event covers the need.
- **Check** (partially automatable) — Force installation failure and nested dispatch. Trace removal through WM_NCDESTROY and verify no late data access.

## WIN32-105

**Message forwarding** · Win32 SUBCLASSPROC registered with SetWindowSubclass. Separate from original window procedures.

For an unhandled message in a SUBCLASSPROC, you **MUST** continue the subclass chain.

- `return DefSubclassProc(hwnd, msg, wParam, lParam);` for unhandled messages. Consumed messages use their documented result. An original WNDPROC has a different forwarding contract.
- **Check** (partially automatable) — Trace an unhandled message to a second subclass and verify normal input, resizing and destruction.

## WIN32-106

**Native callback exception containment** · Native Windows callbacks on x86, x64 and ARM64. Do not depend on architecture-specific uncaught exception handling.

At a window procedure boundary, you **MUST NOT** allow C++ exceptions to escape the callback.

- Contain a failing optional observer locally, record via a nonthrowing sink, then forward the unhandled message. Use message-specific failure handling or terminate deliberately if invariants are lost. A proven nonthrowing path needs no catch.
- **Check** (partially automatable) — Inject observer failure. Verify the documented message result, logging and no escaping exception.

## WIN32-107

**Coordinate units** · WinUI 3 XamlRoot and native display APIs. Confirm process and thread DPI awareness first.

When mixing XAML layout and native coordinates, you **MUST** use the callee's coordinate space and refresh scale-dependent values when DPI changes.

- For a physical extent derived from a XAML root use `auto px = std::lround(dip * root.RasterizationScale());` with cmath and a valid root. Leave framework sizing to WinUI. Check awareness and coordinate origin for window-relative or screen coordinates.
- **Check** (partially automatable) — Move between differently scaled monitors. Verify native bounds, placement, hit testing and the effective awareness manifest.
