# Cap'n Proto Concurrency

Processes actors channels async tasks transactions and distribution.

## Eventual sends

- Feature slug: `eventual-sends`
- Support: built in

Queue a message for later delivery and return a promise.

## Promise pipelining

- Feature slug: `promise-pipelining`
- Support: built in
- Reference: https://www.erights.org/elib/distrib/pipeline.html

Send further requests to a promised result before it resolves.
