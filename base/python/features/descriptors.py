class PositiveNumber:
    def __set_name__(self, owner: type, name: str) -> None:
        self.private_name = f"_{name}"

    def __get__(self, obj: object, objtype: type | None = None) -> int:
        return getattr(obj, self.private_name)

    def __set__(self, obj: object, value: int) -> None:
        if value <= 0:
            raise ValueError("must be positive")
        setattr(obj, self.private_name, value)


class Product:
    price = PositiveNumber()


item = Product()
item.price = 25
print(item.price)
try:
    item.price = -5
except ValueError as error:
    print(error)
