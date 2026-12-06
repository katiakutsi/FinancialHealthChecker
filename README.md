# Financial Health Check (iOS)

## How to run
- Xcode 16+, iOS 17+ simulator, Swift 6.
- Open `FinancialHealthChecker.xcodeproj`, pick an iPhone simulator, press Run.
- Tests: ⌘U on the `FinancialHealthChecker` scheme runs all package tests.
- No third-party dependencies: only Apple frameworks.

## Architecture
Six local Swift packages and a thin App target that wires them together.

```
App ──▶ Presentation ──▶ Domain, DesignSystem
 └────▶ Data ──▶ Domain, Networking, Storage
```

Domain (entities, use cases, validation) depends on nothing. Data and
Presentation depend on Domain but not on each other, so either can change
without touching the other.

## Key decisions
- **The server owns the session; the app stores only its id** (UserDefaults).
  This is how the session survives a force quit: on relaunch the app resumes
  with the same id.
- **The id is saved before the first request**, so a retry after a lost reply
  resumes the same session instead of creating a second one.
- **Session errors:** a stale resubmit (400) resyncs silently; an unknown
  session (404) starts over or returns to Intro with a notice; a validation
  error (422) is shown under the input; anything else shows "try again".
- **Swift 6 strict concurrency:** view models are `@MainActor`; the protocols
  they call are `Sendable`. A double tap is blocked by a flag set before the
  first `await`.

## Assumptions and trade-offs
- The minimum selection count also applies to optional questions; the server
  has the final say.
- Unknown question types are decoded as `unsupported` instead of failing.
- Six packages is more setup than one target, but the compiler enforces the
  dependency direction.
- Unit tests cover validation, every session path and error mapping.
  Success-path decoding is covered by the manual script in
  [TESTING.md](TESTING.md).

## What I would do next
- Unit tests for success-path decoding and the request shape.
- More view-model and coordinator tests.

## Time spent
About 25 hours.