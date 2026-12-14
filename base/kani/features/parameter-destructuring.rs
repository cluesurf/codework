struct Point {
    x: i32,
    y: i32,
}

fn manhattan(Point { x, y }: Point) -> i32 {
    x.abs() + y.abs()
}

#[kani::proof]
fn verify_parameter_destructuring() {
    assert_eq!(manhattan(Point { x: -3, y: 4 }), 7);
    assert_eq!(manhattan(Point { x: 0, y: 5 }), 5);

    let x: i32 = kani::any();
    let y: i32 = kani::any();
    kani::assume((-1_000..=1_000).contains(&x) && (-1_000..=1_000).contains(&y));
    assert!(manhattan(Point { x, y }) >= 0);
}
