# Lean 4 Concurrency

Processes actors channels async tasks transactions and distribution.

## Threads

- Feature slug: `threads`
- Support: built in

Create independently scheduled execution streams sharing memory.

## Work stealing task scheduler

- Feature slug: `work-stealing-task-scheduler`
- Support: built in

Balance lightweight tasks dynamically across CPU cores using per-worker deques.

## Channels

- Feature slug: `channels`
- Support: library

Send typed values between concurrent computations.

## Structured concurrency

- Feature slug: `structured-concurrency`
- Support: library

Tie child tasks to a lexical parent lifetime.
