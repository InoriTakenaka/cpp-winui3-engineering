# Callbacks and interop

## C++/WinRT and event lifetime

**Use** when adding projected objects, handlers, subscriptions or timers. Inspect the IDL, actual source and receiver lifetimes, activation count, apartment, event delivery and teardown. Read [projection](cpp-winrt.md) WINRT-101–104, [lifetime](object-lifetime.md) LIFETIME-101 and LIFETIME-104 and [UI](winui3-xaml.md) UI-101 for windows.

1. Identify who owns the projected handle and any implementation borrow. Trace both sides of every callback, including what retains the delegate. Decide if delivery must keep the owner alive. Avoid cycles.
2. Register once per active interval. Store a revoker when supported or a token with a viable removal path. Ensure in-flight delivery cannot dereference a released or inactive target. Revoke before required dependencies disappear.
3. For an active clock, read the actual time each tick at display precision. A UI timer is normally enough. For external data prefer reliable notifications. When polling is warranted, bound intervals, failure retries and concurrent work. Stop at deactivation. See [performance](performance.md) PERF-101–102.

**Finish** by reactivating, closing before delivery and checking invocation counts, stale effects and eventual destruction. A timer setup test cannot establish that ticks stop.

## Introduce an asynchronous operation

**Use** for deferred initialization, slow I/O, expensive work, workers and callback continuations. Inspect the latency source, input ownership, thread model, request replacement policy and shutdown sequence. Read [lifetime](object-lifetime.md) LIFETIME-102–103, [projection](cpp-winrt.md) WINRT-104–105 and [scheduling](threading-and-async.md) THREAD-101–107.

1. Keep cheap work inline. Await a suitable async API or bound expensive computation. Copy or transfer inputs before suspension. Prefer synchronous event forwarding to a named coroutine with owned parameters. Account for the receiver and last release thread.
2. Assign one terminal observer. Handle errors in detached entry points and separately enqueued callbacks. Avoid UI-dependent joins and locks spanning suspension. Capture the owning queue where appropriate. Handle rejection without doing UI work on a worker.
3. For replaceable output, compare a request generation and active state on the UI thread. Serialize or commit required effects separately. Stop intake, invalidate optional results, request cooperative cancellation and let the existing consumer observe completion before releasing needed resources.

**Finish** by delaying work, reversing completion order, closing during work and injecting failure or queue rejection where feasible. Verify UI thread, resulting data, no late effects and process exit. Report unforced interleavings.

## Integrate Win32

**Use** for native ownership, API calls, messages or coordinates. Inspect the projected alternative, window owner, handle contract, return value, error channel, calling thread and units. Read [Win32](win32-interop.md) WIN32-101–107 as applicable and [COM](cpp-winrt.md) WINRT-102–104 for interface transfers.

1. Prefer a supported projected API if sufficient. Obtain a checked borrowed HWND for the specific live window. Keep native acquisition, immediate error capture and matching cleanup together.
2. Only subclass for a concrete message requirement. Handle reentry, callback data lifetime, forwarding, failure and removal on the owner thread. Contain exceptions at the correct boundary. Convert coordinates once for the target API.

**Finish** by exercising failure, repeated open/close and owner recreation. For hooks check nested and unhandled messages. For placement move across monitor scales. Check error preservation and stable resource counts.
