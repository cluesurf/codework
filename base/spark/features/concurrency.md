# SPARK Concurrency

Processes actors channels async tasks transactions and distribution.

## Data race free type checking

- Feature slug: `data-race-free-type-checking`
- Support: built in

Reject unsynchronized concurrent mutations across threads statically at compile time.

## Protected entries

- Feature slug: `protected-entries`
- Support: built in

Gate synchronized operations on state dependent barriers.

## Threads

- Feature slug: `threads`
- Support: built in

Create independently scheduled execution streams sharing memory.

## Structured concurrency

- Feature slug: `structured-concurrency`
- Support: unsupported

Tie child tasks to a lexical parent lifetime.
