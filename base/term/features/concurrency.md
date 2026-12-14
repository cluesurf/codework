# Term Concurrency

Processes actors channels async tasks transactions and distribution.

## Structured concurrency

- Feature slug: `structured-concurrency`
- Support: built in
- Reference: https://term.surf/guides

mark async tasks await automatically and spawn concurrently with tick.

```tree
task fetch-status
  mark async
  take url, like text
  like number
  firm response, http.get(url)
  back response.status
```
