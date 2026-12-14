# Hale Concurrency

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

## Channels

- Feature slug: `channels`
- Support: built in

Send typed values between concurrent computations.

## Async functions

- Feature slug: `async-functions`
- Support: unsupported

Define computations that may suspend while awaiting results.
