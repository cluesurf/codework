class User:
    def __init__(self, user_id: int, name: str, active: bool) -> None:
        self.id = user_id
        self.name = name
        self.active = active


def sorted_keys(record: object) -> list[str]:
    return sorted(vars(record).keys())


print(sorted_keys(User(7, "Ada", True)))
