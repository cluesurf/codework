class Base:
    def trace(self) -> list[str]:
        return ["Base"]


class Left(Base):
    def trace(self) -> list[str]:
        return ["Left", *super().trace()]


class Right(Base):
    def trace(self) -> list[str]:
        return ["Right", *super().trace()]


class Child(Left, Right):
    def trace(self) -> list[str]:
        return ["Child", *super().trace()]


print([cls.__name__ for cls in Child.__mro__[:-1]])
print(Child().trace())
