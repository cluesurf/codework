fn grade(score: u8) -> &'static str {
    match score {
        90..=100 => "A",
        80..=89 => "B",
        0..=79 => "C",
        _ => "invalid",
    }
}

fn main() {
    println!("{} {} {}", grade(95), grade(80), grade(65));
}
