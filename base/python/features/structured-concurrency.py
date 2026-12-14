import asyncio


async def multiply(a: int, b: int) -> int:
    return a * b


async def add(a: int, b: int) -> int:
    return a + b


async def scoped_sum() -> int:
    async with asyncio.TaskGroup() as group:
        first = group.create_task(multiply(2, 21))
        second = group.create_task(add(1, 1))
    return first.result() + second.result()


print(asyncio.run(scoped_sum()))
