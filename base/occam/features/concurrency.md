# Occam Concurrency

Processes actors channels async tasks transactions and distribution.

## Data race free type checking

- Feature slug: `data-race-free-type-checking`
- Support: built in

Reject unsynchronized concurrent mutations across threads statically at compile time.

## Channels

- Feature slug: `channels`
- Support: built in

Send typed values between concurrent computations.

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

## Structured concurrency

- Feature slug: `structured-concurrency`
- Support: built in

Tie child tasks to a lexical parent lifetime.
