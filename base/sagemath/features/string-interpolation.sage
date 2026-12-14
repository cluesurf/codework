def format_status(name, unread_count):
    return f"Hello, {name} ({unread_count} unread)"


status = format_status("Ada", 3)
assert status == "Hello, Ada (3 unread)"
print(status)
