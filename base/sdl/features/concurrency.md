# SDL Concurrency

Processes actors channels async tasks transactions and distribution.

## Selective receive

- Feature slug: `selective-receive`
- Support: built in
- Reference: https://www.erlang.org/docs/26/reference_manual/expressions.html

Remove a matching message while leaving earlier unmatched messages queued.

## Actors

- Feature slug: `actors`
- Support: built in

Encapsulate state behind independently processed messages.

## Channels

- Feature slug: `channels`
- Support: built in

Send typed values between concurrent computations.

## Lightweight processes

- Feature slug: `lightweight-processes`
- Support: built in

Spawn runtime scheduled isolated computations.

## Mailboxes

- Feature slug: `mailboxes`
- Support: built in

Queue messages addressed to a process.

## Signals and slots

- Feature slug: `signals-and-slots`
- Support: built in

Connect event sources to callable observers.

## Structured concurrency

- Feature slug: `structured-concurrency`
- Support: unsupported

Tie child tasks to a lexical parent lifetime.
