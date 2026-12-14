def contextual_demo(value: int) -> int:
    match = value * 2
    match value:
        case 0:
            return 0
        case _:
            return match


print(contextual_demo(5))
