# Nirdosha Concurrency

Processes actors channels async tasks transactions and distribution.

## Data race free type checking

- Feature slug: `data-race-free-type-checking`
- Support: built in

Reject unsynchronized concurrent mutations across threads statically at compile time.

## Channels

- Feature slug: `channels`
- Support: built in

Send typed values between concurrent computations.

## Structured concurrency

- Feature slug: `structured-concurrency`
- Support: built in

Tie child tasks to a lexical parent lifetime.

## Threads

- Feature slug: `threads`
- Support: built in

Create independently scheduled execution streams sharing memory.
