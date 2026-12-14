@fieldwise_init
struct Container[T: Copyable & Movable = String](Copyable, Movable):
    var value: T


fn main():
    var text_box = Container("ready")
    var int_box = Container[Int](42)
    print(text_box.value)
    print(int_box.value)
