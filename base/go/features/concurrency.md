# Go Concurrency

Processes actors channels async tasks transactions and distribution.

## Durable resumable workflows

- Feature slug: `durable-resumable-workflows`
- Support: built in

Persist long-running execution state across crashes and restarts transparently.

## Buffered channels

- Feature slug: `buffered-channels`
- Support: built in

Queue a bounded number of sends without a waiting receiver.

## Channel directions

- Feature slug: `channel-directions`
- Support: built in

Restrict a reference to sending or receiving.

## Channels

- Feature slug: `channels`
- Support: built in

Send typed values between concurrent computations.

## Goroutines

- Feature slug: `goroutines`
- Support: built in

Launch a function as a concurrent task with a go statement.

## Lightweight processes

- Feature slug: `lightweight-processes`
- Support: built in

Spawn runtime scheduled isolated computations.

## Rendezvous channels

- Feature slug: `rendezvous-channels`
- Support: built in

Require a sender and receiver to meet for transfer.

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
- Support: library
- Reference: https://go.dev/doc/

Built-in goroutines and channels paired with context and errgroup for scoped cancellation.

```go
results := make(chan int, 2)
go func() { results <- 42 }()
go func() { results <- 7 }()
first, second := <-results, <-results
```

## Async functions

- Feature slug: `async-functions`
- Support: unsupported

Define computations that may suspend while awaiting results.
