struct Meters(Copyable, Movable):
    var amount: Int

    @implicit
    fn __init__(out self, amount: Int):
        self.amount = amount


fn walk_distance(distance: Meters) -> String:
    return t"{distance.amount}m"


fn main():
    print(walk_distance(5))
    print(walk_distance(Meters(12)))
