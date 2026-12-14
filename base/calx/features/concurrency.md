# Calx Concurrency

Processes actors channels async tasks transactions and distribution.

## Data race free type checking

- Feature slug: `data-race-free-type-checking`
- Support: built in

Reject unsynchronized concurrent mutations across threads statically at compile time.

## Structured concurrency

- Feature slug: `structured-concurrency`
- Support: built in

Tie child tasks to a lexical parent lifetime.

## Actors

- Feature slug: `actors`
- Support: library

Encapsulate state behind independently processed messages.

## Threads

- Feature slug: `threads`
- Support: library

Create independently scheduled execution streams sharing memory.
