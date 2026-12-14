# Pony Concurrency

Processes actors channels async tasks transactions and distribution.

## Data race free type checking

- Feature slug: `data-race-free-type-checking`
- Support: built in

Reject unsynchronized concurrent mutations across threads statically at compile time.

## Actor isolation

- Feature slug: `actor-isolation`
- Support: built in

Restrict direct access to state across actor boundaries.

## Actors

- Feature slug: `actors`
- Support: built in

Encapsulate state behind independently processed messages.

## Lightweight processes

- Feature slug: `lightweight-processes`
- Support: built in

Spawn runtime scheduled isolated computations.

## Mailboxes

- Feature slug: `mailboxes`
- Support: built in

Queue messages addressed to a process.

## Work stealing task scheduler

- Feature slug: `work-stealing-task-scheduler`
- Support: built in

Balance lightweight tasks dynamically across CPU cores using per-worker deques.

## Structured concurrency

- Feature slug: `structured-concurrency`
- Support: unsupported

Tie child tasks to a lexical parent lifetime.

## Threads

- Feature slug: `threads`
- Support: unsupported

Create independently scheduled execution streams sharing memory.
