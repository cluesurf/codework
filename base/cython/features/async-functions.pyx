# cython: language_level=3
import asyncio


async def fetch_greeting(str name):
    await asyncio.sleep(0)
    return f"Hello, {name}!"


print(asyncio.run(fetch_greeting("Ada")))
