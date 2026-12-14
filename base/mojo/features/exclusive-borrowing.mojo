from std.collections import List


fn append_value(mut items: List[Int], value: Int):
    items.append(value)


fn main():
    var items: List[Int] = [1, 2]
    append_value(items, 9)
    print(items[0], items[1], items[2])
