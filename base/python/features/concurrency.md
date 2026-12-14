# Python Concurrency

Processes actors channels async tasks transactions and distribution.

## Async iteration

- Feature slug: `async-iteration`
- Support: built in

Request successive stream elements asynchronously.

## Structured concurrency

- Feature slug: `structured-concurrency`
- Support: built in
- Reference: https://docs.python.org/3/

asyncio event loop and TaskGroup structured concurrency in stdlib.

```python
import asyncio

async def fetch_all(urls: list[str]) -> list[str]:
    async with asyncio.TaskGroup() as group:
        tasks = [group.create_task(fetch_one(url)) for url in urls]
    return [task.result() for task in tasks]
```
