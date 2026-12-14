# Mojo uses chained range comparisons in exhaustive if/elif/else branches
# as its idiomatic workaround for numeric range pattern matching.
fn classify_score(score: Int) -> String:
    if score == 100:
        return "perfect"
    elif 80 <= score <= 99:
        return "strong"
    elif 60 <= score <= 79:
        return "passing"
    else:
        return "retry"


fn main():
    print(classify_score(100))
    print(classify_score(88))
    print(classify_score(65))
    print(classify_score(42))
