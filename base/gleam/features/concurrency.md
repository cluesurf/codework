# Gleam Concurrency

Processes actors channels async tasks transactions and distribution.

## Supervision trees

- Feature slug: `supervision-trees`
- Support: library

Restart failed concurrent processes automatically under declarative fault-tolerance hierarchies.

## Actor isolation

- Feature slug: `actor-isolation`
- Support: library

Restrict direct access to state across actor boundaries.

## Actors

- Feature slug: `actors`
- Support: library

Encapsulate state behind independently processed messages.

## Channels

- Feature slug: `channels`
- Support: library

Send typed values between concurrent computations.

## Lightweight processes

- Feature slug: `lightweight-processes`
- Support: library

Spawn runtime scheduled isolated computations.

## Mailboxes

- Feature slug: `mailboxes`
- Support: library

Queue messages addressed to a process.

## Structured concurrency

- Feature slug: `structured-concurrency`
- Support: library
- Reference: https://tour.gleam.run

Typed OTP actors and supervision trees via gleam_otp on BEAM.

```rust
import gleam/otp/actor

// Spawned BEAM processes communicate through typed Subject channels
```
