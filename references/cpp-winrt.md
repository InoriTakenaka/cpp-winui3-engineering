# C++/WinRT

## WINRT-101

**Implementation creation** · SDK 10.0.26100.0 and C++/WinRT 3.1.261203.4 headers checked. Recheck alternate generators.

When using C++/WinRT make or make_self, you **MUST** use a compatible implementation type and retain the appropriate factory result.

- `auto owner = winrt::make_self<Target>();` for implementation access or `auto window = winrt::make<implementation::MainWindow>();` in the project namespace. The tested helpers derive a heap wrapper from the implementation, so leave it non-final. Use projected constructors for externally activatable classes.
- **Check** (partially automatable) — Build actual activations. Check factory return types and keep get_self borrows within a proven owner and provenance.

## WINRT-102

**COM reference transfer** · C++/WinRT com_ptr with COM-style ownership. The called interface defines the transfer.

When crossing a raw interface boundary, you **MUST** match the smart pointer operation to the reference supplied by the caller.

- `winrt::com_ptr<IStream> p; p.copy_from(borrowed);` AddRef-copies a valid borrow. Use an empty p and `p.put()` for an owning typed out parameter. Use attach only to adopt an owned reference. Stay projected where possible.
- **Check** (partially automatable) — Check each input/output contract and observe destruction on success and failed calls with an instrumented object.

## WINRT-103

**ABI exceptions** · Raw COM or WinRT HRESULT boundaries. Use the translator supported by the chosen projection.

In handwritten HRESULT-returning COM methods, you **MUST NOT** let a C++ exception cross the ABI.

- `try { Save(); return S_OK; } catch (...) { return winrt::to_hresult(); }` for a no-output shim with translated exception types. Generated C++/WinRT adapters handle standard projection translation. Initialize out parameters per contract.
- **Check** (partially automatable) — Force a failing Save and confirm the caller receives a failure HRESULT with valid output state.

## WINRT-104

**Apartment ownership** · Windows COM and C++/WinRT. Follow the host contract on framework and pool threads.

For owned threads calling COM or WinRT APIs that require initialization, you **MUST** establish the compatible apartment and balance each successful owned initialization on that thread after dependent objects release.

- Keep generated STA startup. On a dedicated MTA use `winrt::init_apartment(winrt::apartment_type::multi_threaded);` with scoped cleanup invoking `winrt::uninit_apartment();` even on errors. Respect a framework-managed apartment. CoInitializeEx S_FALSE still requires a balance. Failed initialization does not.
- **Check** (partially automatable) — Inspect startup and worker entry/exit paths including exceptions. Confirm model, cleanup counts and marshaling for non-agile objects.

## WINRT-105

**WinRT completion consumption** · Windows Runtime IAsyncAction and IAsyncOperation including progress variants. Other awaitables can have different rules.

For a pending IAsyncAction or IAsyncOperation, you **MUST** assign one completion consumer to each operation instance.

- A coordinator uses `auto result = co_await op;` for a value or `co_await action;` for an action. Distribute completed data to observers. Another owner may request cancellation. Native shared futures follow their own contracts.
- **Check** (partially automatable) — Track each instance through success, cancellation and shutdown. Check for duplicate awaits or Completed assignments.
