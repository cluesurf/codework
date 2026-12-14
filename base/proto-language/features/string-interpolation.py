def format_status(name: str, unread_count: int) -> str:
    return f"Hello, {name} ({unread_count} unread)"


status = format_status("Ada", 3)
assert status == "Hello, Ada (3 unread)"
print(status)
