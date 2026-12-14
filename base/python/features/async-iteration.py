import asyncio
from collections.abc import AsyncIterator


async def count_up(limit: int) -> AsyncIterator[int]:
    for value in range(1, limit + 1):
        await asyncio.sleep(0)
        yield value


async def sum_async_stream(limit: int) -> int:
    total = 0
    async for item in count_up(limit):
        total += item
    return total


print(asyncio.run(sum_async_stream(3)))
print(asyncio.run(sum_async_stream(0)))
