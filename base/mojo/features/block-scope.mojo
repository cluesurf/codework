fn block_scope_demo() -> Tuple[Int, Int]:
    var total = 10
    var inner_total = 0
    if True:
        var total = 25
        inner_total = total
    return (inner_total, total)


fn main():
    var inner_value, outer_value = block_scope_demo()
    print(inner_value, outer_value)
