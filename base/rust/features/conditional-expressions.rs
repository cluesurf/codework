fn classify(temp: i32) -> &'static str {
    let tier = if temp >= 30 {
        "hot"
    } else if temp >= 15 {
        "mild"
    } else {
        "cold"
    };
    tier
}

fn main() {
    println!("{} {} {}", classify(32), classify(20), classify(5));
}
