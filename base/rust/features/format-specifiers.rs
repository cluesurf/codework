fn format_row(label: &str, value: f64) -> String {
    format!("{label:<6}={value:.2}")
}

fn main() {
    let pi_row = format_row("pi", 3.14159);
    let euler_row = format_row("e", 2.71828);
    assert_eq!(pi_row, "pi    =3.14");
    assert_eq!(euler_row, "e     =2.72");
    println!("{pi_row}\n{euler_row}");
}
