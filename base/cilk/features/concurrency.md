# Cilk Concurrency

Processes actors channels async tasks transactions and distribution.

## Structured concurrency

- Feature slug: `structured-concurrency`
- Support: built in

Tie child tasks to a lexical parent lifetime.

## Threads

- Feature slug: `threads`
- Support: built in

Create independently scheduled execution streams sharing memory.

## Work stealing task scheduler

- Feature slug: `work-stealing-task-scheduler`
- Support: built in

Balance lightweight tasks dynamically across CPU cores using per-worker deques.
