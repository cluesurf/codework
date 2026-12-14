module [left_shift, arith_right_shift, logical_right_shift]

left_shift : I32
left_shift = Num.shift_left_by(3i32, 2)

arith_right_shift : I32
arith_right_shift = Num.shift_right_by(-16i32, 2)

logical_right_shift : I32
logical_right_shift = Num.shift_right_zf_by(-16i32, 2)

expect left_shift == 12i32
expect arith_right_shift == -4i32
expect logical_right_shift == 1073741820i32
