import asyncio


async def resolve_name(name):
    await asyncio.sleep(0)
    return name


async def fetch_greeting(name):
    resolved = await resolve_name(name)
    return f"Hello, {resolved}!"


print(asyncio.run(fetch_greeting("Ada")))
