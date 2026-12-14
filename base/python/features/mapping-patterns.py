def handle(event: dict[str, object]) -> int:
    match event:
        case {"type": "click", "x": int(x)}:
            return x
        case _:
            return -1


print(handle({"type": "click", "x": 42, "y": 9}))
print(handle({"type": "hover", "x": 10}))
