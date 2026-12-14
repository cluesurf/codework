# iyi Concurrency

Processes actors channels async tasks transactions and distribution.

## Data race free type checking

- Feature slug: `data-race-free-type-checking`
- Support: built in
- Reference: https://github.com/iyilang/iyi#readme

Reject unsynchronized concurrent mutations across threads statically at compile time.

## Channels

- Feature slug: `channels`
- Support: built in
- Reference: https://github.com/iyilang/iyi#readme

Send typed values between concurrent computations.

## Fibers

- Feature slug: `fibers`
- Support: built in
- Reference: https://github.com/iyilang/iyi#readme

Explicitly suspend and resume cooperating execution contexts.

## Structured concurrency

- Feature slug: `structured-concurrency`
- Support: built in
- Reference: https://github.com/iyilang/iyi#readme

Tie child tasks to a lexical parent lifetime.

## Work stealing task scheduler

- Feature slug: `work-stealing-task-scheduler`
- Support: built in
- Reference: https://github.com/iyilang/iyi#readme

Balance lightweight tasks dynamically across CPU cores using per-worker deques.
