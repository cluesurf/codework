def is_weekend(day: str) -> bool:
    match day:
        case "Sat" | "Sun":
            return True
        case _:
            return False


for name in ("Sat", "Sun", "Mon"):
    print(f"{name} -> {is_weekend(name)}")
