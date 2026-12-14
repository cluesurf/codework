# Term Concurrency

Processes actors channels async tasks transactions and distribution.

## Async functions

- Feature slug: `async-functions`
- Support: built in

Define computations that may suspend while awaiting results.

## Channels

- Feature slug: `channels`
- Support: built in

Send typed values between concurrent computations.

## Structured concurrency

- Feature slug: `structured-concurrency`
- Support: built in
- Reference: https://term.surf/guides

mark async tasks compile to target async functions with explicit wait true and tick spawning.

```tree
load @term/base/hash
  find hash
load @term/base/network/http
  find fetch

task fetch-status
  mark async
  take url, like text
  like number
  save headers, make hash
  save response, fetch(url, headers, 5000, wait true)
  back response.status
```
