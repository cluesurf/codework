# cython: language_level=3

cpdef str format_status(str name, int unread_count):
    return f"Hello, {name} ({unread_count} unread)"


print(format_status("Ada", 3))
