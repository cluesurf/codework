def init_greeter(self, name: str) -> None:
    self.name = name


def greet(self) -> str:
    return f"hi from {self.name}"


DynamicGreeter = type(
    "DynamicGreeter",
    (),
    {"__init__": init_greeter, "greet": greet},
)

instance = DynamicGreeter("Ada")
print(instance.greet(), DynamicGreeter.__name__)
