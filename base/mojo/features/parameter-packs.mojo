fn count_types[*Ts: AnyType](*values: *Ts) -> Int:
    return len(values)


fn main():
    print(count_types(1, "a", True))
    print(count_types())
