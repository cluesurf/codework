# Term Concurrency

Processes actors channels async tasks transactions and distribution.

## Structured concurrency

- Feature slug: `structured-concurrency`
- Support: built in
- Reference: https://term.surf/guides

Async wait tasks lowered to target runtime executors.

```tree
task fetch-status
  wait true
  take url, like text
  like u16
```
