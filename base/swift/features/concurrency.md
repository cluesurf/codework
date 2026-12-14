# Swift Concurrency

Processes actors channels async tasks transactions and distribution.

## Data race free type checking

- Feature slug: `data-race-free-type-checking`
- Support: built in

Reject unsynchronized concurrent mutations across threads statically at compile time.

## Global actors

- Feature slug: `global-actors`
- Support: built in

Associate declarations across types with a shared actor.

## Actor isolation

- Feature slug: `actor-isolation`
- Support: built in

Restrict direct access to state across actor boundaries.

## Actors

- Feature slug: `actors`
- Support: built in

Encapsulate state behind independently processed messages.

## Async functions

- Feature slug: `async-functions`
- Support: built in

Define computations that may suspend while awaiting results.

## Async iteration

- Feature slug: `async-iteration`
- Support: built in

Request successive stream elements asynchronously.

## Structured concurrency

- Feature slug: `structured-concurrency`
- Support: built in
- Reference: https://docs.swift.org/swift-book/

Built-in async/await, actors, and TaskGroup with Sendable checks.

```swift
actor Counter {
    private var value = 0
    func increment() -> Int {
        value += 1
        return value
    }
}
```

## Work stealing task scheduler

- Feature slug: `work-stealing-task-scheduler`
- Support: built in

Balance lightweight tasks dynamically across CPU cores using per-worker deques.
