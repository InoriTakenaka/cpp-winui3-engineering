# Object lifetime

## LIFETIME-101

**Subscription lifetime** · C++/WinRT events. Token and revoker support depend on the source and projection.

When a publisher can outlive a receiver or activation, you **MUST** define when the subscription ends and keep late delivery safe.

- Retain the token from `source.add(handler)` for a native winrt::event and call `source.remove(token);` at deactivation. Have the handler promote a weak target before use. A stored auto_revoke revoker works for supporting sources. A synchronous scoped source can use a proven lifetime bound.
- **Check** (partially automatable) — Register twice across two activations. Check one delivery per event, zero post-close effects and expired weak targets.

## LIFETIME-102

**Coroutine inputs** · C++20 coroutines, including C++/WinRT. Core CP.51 and CP.53 apply to closure and reference hazards.

When state is read after possible suspension, you **MUST** keep the data and any accessed closure alive until their final use.

- Forward from an ordinary lambda to a named `IAsyncAction SaveAsync(winrt::hstring path)` with an owned parameter. A reference is valid only with a proven lifetime across all resumes. Copying a span copies only its view.
- **Check** (partially automatable) — Force suspension, destroy the initiating scope and resume. Review all captures and reference-like parameters.

## LIFETIME-103

**Member access after suspension** · C++/WinRT implementations with weak-reference support. Some objects require an alternate ownership proof.

When a coroutine will use its originating object after yielding, you **MUST** retain a valid owner or promote an earlier weak reference before member access.

- Capture `auto weak = get_weak();` before suspension. Back on the owning queue use `if (auto live = weak.get()) live->Refresh();` with separate active-state checks. Take `auto keep = get_strong();` before suspension for required work and arrange release in a valid apartment. A caller may prove ownership through completion.
- **Check** (partially automatable) — Close while suspended and log destruction thread and last use. Check optional work drops cleanly and required work completes.

## LIFETIME-104

**Timer shutdown** · Check the actual timer class. Microsoft.UI.Dispatching.DispatcherQueueTimer and Microsoft.UI.Xaml.DispatcherTimer have different APIs.

For timers tied to a view or operation, you **MUST** prevent ticks from acting after the active interval ends.

- For a one-shot DispatcherQueueTimer use `timer.IsRepeating(false);`. At deactivation stop it, revoke the handler and guard already queued ticks. A genuinely app-owned timer follows app lifetime. One-shot completion can end the subscription if ownership guarantees it.
- **Check** (partially automatable) — Restart rapidly and close before the deadline. Verify no late mutation, retained listener or recurring wakeups.
