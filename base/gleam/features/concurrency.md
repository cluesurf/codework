# Gleam Concurrency

Processes actors channels async tasks transactions and distribution.

## Supervision trees

- Feature slug: `supervision-trees`
- Support: built in

Restart failed concurrent processes automatically under declarative fault-tolerance hierarchies.

## Structured concurrency

- Feature slug: `structured-concurrency`
- Support: library
- Reference: https://tour.gleam.run

Typed OTP actors and supervision trees via gleam_otp on BEAM.

```rust
import gleam/otp/actor

// Spawned BEAM processes communicate through typed Subject channels
```
