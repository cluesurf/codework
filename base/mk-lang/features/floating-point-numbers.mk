CircleArea(radius: f64): f64 {
    return 3.141592653589793 * radius * radius
}

export Main(sys: &System): WriteError!void {
    area := CircleArea(2.5)
    pos_inf := 1.0 / 0.0
    not_a_num := 0.0 / 0.0
    nan_unequal := not_a_num != not_a_num
    try sys.Print("{area} {pos_inf} {not_a_num} {nan_unequal}\n", (area, pos_inf, not_a_num, nan_unequal))
}
