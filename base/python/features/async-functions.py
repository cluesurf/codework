import asyncio


async def resolve_name(name: str) -> str:
    return name


async def fetch_greeting(name: str) -> str:
    resolved = await resolve_name(name)
    return f"Hello, {resolved}!"


print(asyncio.run(fetch_greeting("Ada")))
