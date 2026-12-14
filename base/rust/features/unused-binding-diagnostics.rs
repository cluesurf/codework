#[deny(unused_variables)]
fn compute_area(width: i32, height: i32) -> i32 {
    // Writing `let extra = width + height;` triggers E/unused_variables.
    let _extra = width + height;
    width * height
}

fn main() {
    println!("{}", compute_area(6, 7));
}
