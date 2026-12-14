function trackScore() -> (int r)
ensures r == 40:
    int score = 10
    score = score + 15
    score = 40
    return score

public export method test():
    assume trackScore() == 40
