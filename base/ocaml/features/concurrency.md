# OCaml Concurrency

Processes actors channels async tasks transactions and distribution.

## Data race free type checking

- Feature slug: `data-race-free-type-checking`
- Support: built in

Reject unsynchronized concurrent mutations across threads statically at compile time.

## Tierless client server splitting

- Feature slug: `tierless-client-server-splitting`
- Support: built in

Write browser and server logic in one module with compiler-generated RPC boundaries.
