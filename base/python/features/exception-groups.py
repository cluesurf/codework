handled: list[str] = []

try:
    raise ExceptionGroup(
        "batch failures",
        [ValueError("bad port"), TimeoutError("slow host")],
    )
except* ValueError as group:
    handled.extend(str(err) for err in group.exceptions)
except* TimeoutError as group:
    handled.extend(str(err) for err in group.exceptions)

print(handled)
