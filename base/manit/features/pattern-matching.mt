fn classify_score(score: int) -> str {
    match score {
        100 => { return "perfect"; }
        80..=99 => { return "strong"; }
        60..=79 => { return "passing"; }
        _ => { return "retry"; }
    }
}
