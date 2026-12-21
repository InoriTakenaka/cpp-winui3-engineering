# Performance

## PERF-101

**Update sources** · WinUI 3 desktop. Availability and reliability of change notifications are API-specific.

When observing external or frequently changing state, you **SHOULD** prefer change notification with scoped subscriptions to repeated polling.

- Use a change event and detach at deactivation. If the API lacks reliable signals, document a latency budget, bounded interval, backoff and stop condition.
- **Check** (partially automatable) — Measure idle wakeups and change latency with a fixed sequence. Include idle and closed windows.

## PERF-102

**Bounded production** · WinUI 3 dispatch and native worker pipelines. There is no fixed worker count or update frequency.

When background production can outrun presentation, you **SHOULD** bound queued work according to whether updates can be discarded.

- For progress, replace the latest snapshot and post once on transition to pending under synchronization. Clear pending on delivery or rejection. Use bounded lossless queues and backpressure for required records. A dedicated worker can isolate a measured blocking API.
- **Check** (partially automatable) — Burst beyond expected load. Record peak backlog, workers, input delay and terminal data integrity.

## PERF-103

**Regression measurement** · Release-equivalent MSVC builds, comparable OS, runtime and device profiles.

For a performance claim or optimization, you **SHOULD** compare equivalent optimized builds and workloads against a recorded baseline.

- Collect repeated cold and warm starts plus first use, input delay and memory on the same device. For a correctness fix with no performance claim, record a smoke check or a reason measurement is irrelevant.
- **Check** (partially automatable) — Use VS Profiler or WPR/WPA. Retain traces, inputs, run counts, variability and product threshold.
