fn is_weekend(day: &str) -> bool {
    match day {
        "Sat" | "Sun" => true,
        _ => false,
    }
}

fn main() {
    println!("{} {} {}", is_weekend("Sat"), is_weekend("Sun"), is_weekend("Mon"));
}
