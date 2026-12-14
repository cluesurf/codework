// IEEE-754 binary floating-point arithmetic, Infinity, and NaN
def circle_area(radius: float) -> float:
    return 3.141592653589793 * radius * radius

let area = circle_area(2.5)
let pos_inf = 1.0 / 0.0
let not_a_num = 0.0 / 0.0

assert not_a_num != not_a_num
print(area)
print(pos_inf)
