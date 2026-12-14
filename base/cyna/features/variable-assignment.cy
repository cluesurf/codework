fn compute_score(): i32 {
    var score: i32 = 10;
    score = score + 15;
    score = 40;
    return score;
}

fn main(): i32 {
    return if compute_score() == 40 { 0 } else { 1 };
}
