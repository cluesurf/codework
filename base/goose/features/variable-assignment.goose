fn updateScore() -> i32 {
    var score = 10;
    score = score + 15;
    score = 40;
    return score;
}

fn main() {
    print(updateScore()); // 40
}
