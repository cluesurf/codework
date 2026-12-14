# Crystal Concurrency

Processes actors channels async tasks transactions and distribution.

## Buffered channels

- Feature slug: `buffered-channels`
- Support: built in

Queue a bounded number of sends without a waiting receiver.

## Channels

- Feature slug: `channels`
- Support: built in

Send typed values between concurrent computations.

## Fibers

- Feature slug: `fibers`
- Support: built in

Explicitly suspend and resume cooperating execution contexts.

## Lightweight processes

- Feature slug: `lightweight-processes`
- Support: built in

Spawn runtime scheduled isolated computations.

## Select statements

- Feature slug: `select-statements`
- Support: built in

Choose among ready communication operations.

## Work stealing task scheduler

- Feature slug: `work-stealing-task-scheduler`
- Support: built in

Balance lightweight tasks dynamically across CPU cores using per-worker deques.

## Structured concurrency

- Feature slug: `structured-concurrency`
- Support: unsupported

Tie child tasks to a lexical parent lifetime.
