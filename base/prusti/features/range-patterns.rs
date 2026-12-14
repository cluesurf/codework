fn grade(score: u8) -> &'static str {
    match score {
        90..=100 => "A",
        80..=89 => "B",
        0..=79 => "C",
        _ => "invalid",
    }
}

fn main() {
    assert_eq!(grade(95), "A");
    assert_eq!(grade(80), "B");
    assert_eq!(grade(65), "C");
}
