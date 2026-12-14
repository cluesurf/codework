from std.collections import List


fn first_or_default[T: Copyable & Movable](items: List[T], fallback: T) -> T:
    if len(items) > 0:
        return items[0]
    return fallback


fn main():
    print(first_or_default([10, 20], 0))
    print(first_or_default(List[String](), "none"))
