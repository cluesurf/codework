# OCaml Concurrency

Processes actors channels async tasks transactions and distribution.

## Data race free type checking

- Feature slug: `data-race-free-type-checking`
- Support: built in

Reject unsynchronized concurrent mutations across threads statically at compile time.

## Fibers

- Feature slug: `fibers`
- Support: built in

Explicitly suspend and resume cooperating execution contexts.

## Threads

- Feature slug: `threads`
- Support: built in

Create independently scheduled execution streams sharing memory.

## Tierless client server splitting

- Feature slug: `tierless-client-server-splitting`
- Support: library

Write browser and server logic in one module with compiler-generated RPC boundaries.

## Channels

- Feature slug: `channels`
- Support: library

Send typed values between concurrent computations.

## Structured concurrency

- Feature slug: `structured-concurrency`
- Support: library

Tie child tasks to a lexical parent lifetime.

## Work stealing task scheduler

- Feature slug: `work-stealing-task-scheduler`
- Support: library

Balance lightweight tasks dynamically across CPU cores using per-worker deques.
