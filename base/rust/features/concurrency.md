# Rust Concurrency

Processes actors channels async tasks transactions and distribution.

## Data race free type checking

- Feature slug: `data-race-free-type-checking`
- Support: built in

Reject unsynchronized concurrent mutations across threads statically at compile time.

## Async functions

- Feature slug: `async-functions`
- Support: built in

Define computations that may suspend while awaiting results.

## Channels

- Feature slug: `channels`
- Support: library

Send typed values between concurrent computations.

## Structured concurrency

- Feature slug: `structured-concurrency`
- Support: library
- Reference: https://doc.rust-lang.org/book/

Language async/await syntax paired with ecosystem runtimes like tokio.

```rust
async fn fetch_status(url: &str) -> Result<u16, Error> {
    let response = client.get(url).await?;
    Ok(response.status())
}
```

Tradeoff: No single built-in executor ships in std, so libraries sometimes specialize for one async runtime.

## Threads

- Feature slug: `threads`
- Support: library

Create independently scheduled execution streams sharing memory.

## Work stealing task scheduler

- Feature slug: `work-stealing-task-scheduler`
- Support: library

Balance lightweight tasks dynamically across CPU cores using per-worker deques.
