# C++20

## CPP-101

**Borrowed ranges** · C++20 non-owning views, iterators and references, including std::span.

When passing a view, iterator or reference, you **MUST** keep its backing storage valid through the last access.

- `std::vector<int> v{1}; std::span<const int> s{v}; consume(s);` with synchronous consumption. Pass an owning copy across the boundary or prove an enclosing lifetime.
- **Check** (partially automatable) — Trace invalidations and exercise delayed access after caller exit in an instrumented build.

## CPP-102

**Scope-bound resource ownership** · C++20 native values and resource handles. COM transfer rules still apply at ABI boundaries.

When acquiring a native object or allocation, you **SHOULD** give it a value owner or RAII wrapper immediately.

- `auto doc = std::make_unique<Document>();` for exclusive heap ownership. Prefer a local value when possible. Use a shared owner only for independent co-owners. Borrowers do not release.
- **Check** (partially automatable) — Force failure after acquisition and count releases. Trace moves and shared back-links.

## CPP-103

**Recoverable state changes** · Native C++20 operations with recoverable failure. Swap guarantees depend on the value type and allocator.

When parsing or editing an existing model, you **SHOULD** define the failure guarantee and validate before publishing changes.

- `auto next = parse(input); validate(next); rows.swap(next);` for compatible vectors and a nonthrowing swap. For streaming or external writes specify partial progress and recovery instead.
- **Check** (partially automatable) — Inject parsing and validation failures. Compare visible state with the promised guarantee.

## CPP-104

**Self-contained headers** · MSVC C++20 first-party public headers, compiled without /Yu. Exclude generator-internal headers.

For reusable native headers, you **SHOULD** include what declarations need and keep implementation-only includes in source files.

- Include `<span>` for `void draw(std::span<const int>);`. Forward-declare an owned project type used only by pointer if completeness permits. Generated headers follow their generator's inclusion contract.
- **Check** (fully automatable) — Compile each designated public header first in a minimal translation unit with PCH disabled and the documented public defines.

## CPP-105

**Constrained generic code** · C++20 concepts with the matching standard library headers.

When an operation genuinely spans several representations, you **MAY** use a named concept or a standard constraint matching the operations.

- With `<concepts>`, `template<std::integral T> constexpr bool positive(T x) { return x > 0; }` for an integral family including bool. Prefer a concrete function for one representation. Narrow the concept if bool is invalid.
- **Check** (manual review required) — Name actual callers and inspect the accepted types. Check a rejected instantiation and diagnostic.

## CPP-106

**Incidental copying** · C++20 value and move semantics. Benchmark optimized binaries for the actual target architecture.

For read-only calls on large buffers, you **SHOULD NOT** copy or allocate a full buffer without a lifetime or measured cost reason.

- `void inspect(Buffer const& data);` for immediate reads. Pass by value for an owned transfer and move from the finished producer. Cheap values, intentional snapshots and isolation across workers are valid.
- **Check** (partially automatable) — Review call sites and compare allocations on the same workload before tuning.
