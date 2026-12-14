def prepend[Head, *Tail](
    head: Head,
    tail: tuple[*Tail],
) -> tuple[Head, *Tail]:
    return (head, *tail)


combined = prepend(1, ("a", True))
print(combined)
