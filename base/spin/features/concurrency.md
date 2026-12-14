# Spin Concurrency

Processes actors channels async tasks transactions and distribution.

## Selective receive

- Feature slug: `selective-receive`
- Support: built in
- Reference: https://www.erlang.org/docs/26/reference_manual/expressions.html

Remove a matching message while leaving earlier unmatched messages queued.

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

## Rendezvous channels

- Feature slug: `rendezvous-channels`
- Support: built in

Require a sender and receiver to meet for transfer.

## Select statements

- Feature slug: `select-statements`
- Support: built in

Choose among ready communication operations.

## Threads

- Feature slug: `threads`
- Support: built in

Create independently scheduled execution streams sharing memory.

## Structured concurrency

- Feature slug: `structured-concurrency`
- Support: unsupported

Tie child tasks to a lexical parent lifetime.
