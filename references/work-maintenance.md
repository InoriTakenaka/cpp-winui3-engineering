# Maintenance

## Review uncommitted changes

**Use** for a review or defect assessment. Identify the real repository, intended behavior, supported targets and available comparison. Read the changed material and adjacent consumers. Use the entrypoint risk scan. For callback changes select applicable [lifetime](object-lifetime.md) LIFETIME-101–104 and [threading](threading-and-async.md) THREAD-101–107 sections. For changed tests or assertions see [testing](testing-and-diagnostics.md) TEST-101–102.

1. In Git inspect `git status --short`, `git diff`, `git diff --cached` and relevant untracked contents. For a non-Git directory use the supplied baseline and disclose gaps. Leave files and staging alone.
2. Trace a concrete trigger through success, failure and teardown. Inspect effective configuration for build defects and follow changed ownership into unchanged code. Check mandatory rules before preferences. Avoid speculative defects and style-only demands.
3. Use available non-mutating checks or an authorized isolated copy. Never alter the reviewed worktree merely to prove a point.

**Finish** with prioritized findings containing location, trigger, impact, relevant ID, smallest correction and regression check. Separate evidence from inference. State remaining gaps and explicitly say if no actionable finding is supported.

## Refactor

**Use** for behavior-preserving changes. Identify the present cost and invariants, ABI, XAML and activation names, tests and teardown. Read [design](architecture.md) ARCH-101–104, [C++](cpp20.md) CPP-101–104 and [build](msbuild.md) BUILD-102 and BUILD-110 for file moves.

Capture behavior first. Simplify one real boundary at a time. Prefer extracting a function or transferring state to the actual owner. Remove a layer only after accounting for selection, validation, failure, lifetimes and every consumer. Preserve user changes and unrelated architecture.

**Finish** with before/after behavior and failure checks, rebuild of affected consumers, generation checks for moved items, repeated teardown and a specific explanation of what got simpler.

## Investigate UI performance

**Use** for startup delay, stutter, CPU, wakeups or retention. Inspect the affected interaction, known-good build, hardware, data, runtime and baseline. Read [performance](performance.md) PERF-101–103, [threading](threading-and-async.md) THREAD-104–107 and [diagnostics](testing-and-diagnostics.md) DIAG-102.

Compare equivalent optimized builds with symbols. Separate startup, first use, sustained activity and idle. Use VS Profiler for call/allocation costs and WPR/WPA for CPU, scheduling, I/O and waits. Correlate a blocked UI stack, runnable CPU, backlog or retained targets with the symptom. Test one plausible cause at a time. Preserve final values and required operations.

**Finish** with repeated comparable measurements, variability and adjacent regressions checked. If evidence is incomplete, identify the next discriminating observation without claiming improvement.
