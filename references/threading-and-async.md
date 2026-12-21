# Threading and async

## THREAD-101

**UI affinity** · WinUI 3 thread-affine members. Use Microsoft.UI.Dispatching where applicable, not Windows.System queue assumptions.

When invoking a thread-affine XAML member, you **MUST** run the access on the owning UI thread.

- Capture the queue in the view and dispatch the update. Inside the callback check `queue.HasThreadAccess()` before changing a TextBlock. Use direct access when already on the owner thread. Explicitly agile APIs follow their contracts.
- **Check** (partially automatable) — Force completion on a pool thread and verify the mutation thread matches the window owner, including error paths.

## THREAD-102

**Rejected dispatch** · Windows App SDK Microsoft.UI.Dispatching.DispatcherQueue.TryEnqueue. Awaitable wrappers may signal failure differently.

When progress, cleanup or a result uses TryEnqueue, you **MUST** define what happens when the post fails.

- `if (!queue.TryEnqueue(deliver)) discardPreview();` for an optional result and thread-safe discard. Handle exceptional failures at the operation boundary. Arrange mandatory cleanup independently before shutdown. An ignorable post may explicitly document why dropping it is safe.
- **Check** (partially automatable) — Force a false return and ensure pending flags clear, required resources release and no worker touches UI.

## THREAD-103

**Obsolete results** · Application-level ordering for WinUI 3. Dispatcher priority does not encode business freshness.

When requests can overlap or views deactivate, you **MUST** ensure only the result authorized by the operation's ordering policy is applied.

- For replaceable results on the UI thread use `if (!closing && request == current) apply(value);`. Advance current on invalidation. Serialize writes or implement a commit protocol for lossless operations. A single non-overlapping request can use an activity check.
- **Check** (partially automatable) — Complete B before A, then close before delivery. Verify latest state and all required write outcomes.

## THREAD-104

**UI wait cycles** · C++20 waits and WinRT async operations on message-loop threads, including implicit joins.

When completion requires UI progress, you **MUST NOT** block the UI thread waiting for that completion.

- Use `co_await SaveAsync();` and observe errors on a live continuation. A dedicated MTA test entry can block on independent work. Audit implicit joins too.
- **Check** (partially automatable) — Trace the wait graph including destructors. Delay completion and confirm input and close remain responsive.

## THREAD-105

**Data races** · C++20 shared-memory semantics. Apartment agility does not synchronize mutable fields.

For mutable state shared between threads, you **MUST NOT** allow conflicting non-atomic accesses without a happens-before relationship.

- Guard all accesses to the same state with `std::scoped_lock guard{mutex};` and publish snapshots after unlocking. Confine state to one queue or use a correctly specified atomic protocol for independent signals.
- **Check** (partially automatable) — Map every reader and writer to its synchronization. Stress concurrent cancellation and replacement. Stress alone cannot prove absence of races.

## THREAD-106

**Locks across suspension** · C++20 coroutine and callback boundaries. Ordinary mutexes have ownership constraints.

When a scope can suspend or call unknown handlers, you **SHOULD NOT** carry a blocking lock across that boundary.

- `{ std::scoped_lock lock{gate}; snapshot = state; } co_await send(snapshot);` Use a serialization queue or a suspension-aware facility whose ownership and progress guarantees have been verified.
- **Check** (manual review required) — Inspect lock scope at callbacks, awaits, cancellation and exception exits. Apply Core CP.22 and CP.52.

## THREAD-107

**Work shutdown** · C++/WinRT cancellation is cooperative. Check the chosen operation's propagation support and the actual host close contract.

When an operation can outlive its initiator, you **MUST** specify who stops intake and how completion, failure and resource release are observed.

- Invalidate delivery, request `op.Cancel();`, check a producer token between chunks and let the existing consumer drain or report failure before releasing dependencies. An independent app owner can let work finish. Handle exceptions inside each detached entry point and each separately scheduled callback.
- **Check** (partially automatable) — Close before start, during work and before delivery. Inject slow cancellation and failures. Verify data, bounded exit and single terminal observation.
