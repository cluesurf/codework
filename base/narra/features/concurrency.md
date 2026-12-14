# Narra Concurrency

Processes actors channels async tasks transactions and distribution.

## Data race free type checking

- Feature slug: `data-race-free-type-checking`
- Support: built in

Reject unsynchronized concurrent mutations across threads statically at compile time.

## Structured concurrency

- Feature slug: `structured-concurrency`
- Support: unsupported

Tie child tasks to a lexical parent lifetime.
