class User:
    def __init__(self, user_id, name, active):
        self.id = user_id
        self.name = name
        self.active = active


def sorted_keys(record):
    return sorted(record.__dict__.keys())


print(sorted_keys(User(7, "Ada", True)))
