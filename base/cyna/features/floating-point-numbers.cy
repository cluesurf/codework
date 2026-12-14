fn circle_area(radius: f64): f64 {
    return 3.141592653589793 * radius * radius;
}

fn main(): i32 {
    const area: f64 = circle_area(2.5);
    const pos_inf: f64 = 1.0 / 0.0;
    const not_a_num: f64 = 0.0 / 0.0;
    const ok: bool = area > 19.6349 && area < 19.6350 && pos_inf > 1.0e308 && not_a_num != not_a_num;
    return if ok { 0 } else { 1 };
}
