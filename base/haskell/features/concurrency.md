# Haskell Concurrency

Processes actors channels async tasks transactions and distribution.

## Dataflow variables

- Feature slug: `dataflow-variables`
- Support: built in

Suspend readers until a single assignment supplies information.

## Retry on dependency change

- Feature slug: `retry-on-dependency-change`
- Support: built in

Suspend a transaction until relevant observed state changes.

## Buffered channels

- Feature slug: `buffered-channels`
- Support: built in

Queue a bounded number of sends without a waiting receiver.

## Channels

- Feature slug: `channels`
- Support: built in

Send typed values between concurrent computations.

## Lightweight processes

- Feature slug: `lightweight-processes`
- Support: built in

Spawn runtime scheduled isolated computations.

## Software transactional memory

- Feature slug: `software-transactional-memory`
- Support: built in

Commit coordinated updates to shared references atomically.

## Threads

- Feature slug: `threads`
- Support: built in

Create independently scheduled execution streams sharing memory.

## Work stealing task scheduler

- Feature slug: `work-stealing-task-scheduler`
- Support: built in

Balance lightweight tasks dynamically across CPU cores using per-worker deques.

## Choreographic programming

- Feature slug: `choreographic-programming`
- Support: library

Write a global multi-party distributed protocol and project local endpoint code automatically.

## Mobile closure serialization

- Feature slug: `mobile-closure-serialization`
- Support: library

Serialize live functions and their dependencies to execute on remote cluster nodes.

## Structured concurrency

- Feature slug: `structured-concurrency`
- Support: library

Tie child tasks to a lexical parent lifetime.
