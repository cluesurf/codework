module PatternMatch

str classifyScore(int score) {
    switch (score) {
        case 100: return "perfect";
        case int s: if (s >= 80 && s <= 99) return "strong";
                    else if (s >= 60 && s <= 79) return "passing";
                    else return "retry";
    }
    return "retry";
}
