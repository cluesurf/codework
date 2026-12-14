def format_status(name: str, unread_count: int) -> str:
    return f"Hello, {name} ({unread_count} unread)"


assert format_status("Ada", 3) == "Hello, Ada (3 unread)"
