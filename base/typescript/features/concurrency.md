# TypeScript Concurrency

Processes actors channels async tasks transactions and distribution.

## Durable resumable workflows

- Feature slug: `durable-resumable-workflows`
- Support: built in

Persist long-running execution state across crashes and restarts transparently.

## Async functions

- Feature slug: `async-functions`
- Support: built in

Define computations that may suspend while awaiting results.

## Async iteration

- Feature slug: `async-iteration`
- Support: built in

Request successive stream elements asynchronously.

## Threads

- Feature slug: `threads`
- Support: library

Create independently scheduled execution streams sharing memory.

## Structured concurrency

- Feature slug: `structured-concurrency`
- Support: workaround
- Reference: https://www.typescriptlang.org/docs/

Event-loop async/await and Promise combinators without automatic sibling cancellation.

```typescript
async function loadCatalog(urls: string[]): Promise<Response[]> {
  return Promise.all(urls.map(url => fetch(url)))
}
```
