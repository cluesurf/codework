import asyncio


async def run_scope(fail_fast: bool) -> tuple[bool, bool]:
    failed = False
    cancelled = False
    async def fast_fail() -> None:
        await asyncio.sleep(0)
        if fail_fast:
            raise RuntimeError("fast failure")
    async def slow_worker() -> None:
        nonlocal cancelled
        try:
            for _ in range(5):
                await asyncio.sleep(0.01)
        except asyncio.CancelledError:
            cancelled = True
            raise
    try:
        async with asyncio.TaskGroup() as group:
            group.create_task(slow_worker())
            group.create_task(fast_fail())
    except* RuntimeError:
        failed = True
    return (failed, cancelled)

print(asyncio.run(run_scope(fail_fast=True)))
print(asyncio.run(run_scope(fail_fast=False)))
