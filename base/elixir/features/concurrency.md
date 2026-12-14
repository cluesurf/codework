# Elixir Concurrency

Processes actors channels async tasks transactions and distribution.

## Hot code replacement

- Feature slug: `hot-code-replacement`
- Support: built in

Load new module code while existing processes continue.

## Location transparent messaging

- Feature slug: `location-transparent-messaging`
- Support: built in

Send messages to local or remote processes using identical language syntax.

## Process links

- Feature slug: `process-links`
- Support: built in

Propagate exit signals between connected processes.

## Process monitors

- Feature slug: `process-monitors`
- Support: built in

Receive one way notification when an observed process ends.

## Selective receive

- Feature slug: `selective-receive`
- Support: built in
- Reference: https://www.erlang.org/docs/26/reference_manual/expressions.html

Remove a matching message while leaving earlier unmatched messages queued.

## Supervision trees

- Feature slug: `supervision-trees`
- Support: built in

Restart failed concurrent processes automatically under declarative fault-tolerance hierarchies.

## Actor isolation

- Feature slug: `actor-isolation`
- Support: built in

Restrict direct access to state across actor boundaries.

## Actors

- Feature slug: `actors`
- Support: built in

Encapsulate state behind independently processed messages.

## Agents

- Feature slug: `agents`
- Support: built in

Queue functions that update independent state asynchronously.

## Lightweight processes

- Feature slug: `lightweight-processes`
- Support: built in

Spawn runtime scheduled isolated computations.

## Mailboxes

- Feature slug: `mailboxes`
- Support: built in

Queue messages addressed to a process.

## Structured concurrency

- Feature slug: `structured-concurrency`
- Support: built in

Tie child tasks to a lexical parent lifetime.

## Work stealing task scheduler

- Feature slug: `work-stealing-task-scheduler`
- Support: built in

Balance lightweight tasks dynamically across CPU cores using per-worker deques.

## Conflict free replicated types

- Feature slug: `conflict-free-replicated-types`
- Support: library

Synchronize concurrent distributed state automatically using convergent merge semantics.
