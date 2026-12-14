class SecretCounter:
    def __init__(self) -> None:
        self.__count = 0

    def next(self) -> int:
        self.__count += 1
        return self.__count


counter = SecretCounter()
print(counter.next())
print(counter.next())

try:
    _ = counter.__count
except AttributeError as error:
    print(f"blocked external access: {error}")
