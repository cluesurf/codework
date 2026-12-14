fn classify_score(score: Int) -> String:
    var status: String
    if score >= 50:
        status = "high"
    else:
        status = "low"
    # Omitting the else assignment is rejected at compile time.
    return status


fn main():
    print(classify_score(72))
    print(classify_score(30))
