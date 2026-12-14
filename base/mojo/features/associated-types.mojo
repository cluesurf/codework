trait Container:
    associatedtype Item: Copyable & Movable

    fn get(self) -> Self.Item:
        pass


@fieldwise_init
struct IntBox(Container, Copyable, Movable):
    comptime Item = Int
    var value: Int

    fn get(self) -> Int:
        return self.value


fn main():
    var box = IntBox(42)
    print(box.get())
