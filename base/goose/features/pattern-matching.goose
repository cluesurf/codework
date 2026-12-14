fn classifyScore(score: i32) -> u8[:] {
    return match score {
        100 => "perfect",
        80..99 => "strong",
        60..79 => "passing",
        _ => "retry",
    };
}

fn main() {
    print(classifyScore(100), " ", classifyScore(88));
    print(classifyScore(65), " ", classifyScore(42));
}
