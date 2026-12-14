fn swap_and_scale(mut left: Int, mut right: Int, factor: Int):
    var original_left = left
    left = right * factor
    right = original_left * factor


fn main():
    var first = 2
    var second = 5
    swap_and_scale(first, second, 10)
    print(first, second)
    # swap_and_scale(first, first, 10) fails at compile time (overlapping `mut` borrow).
