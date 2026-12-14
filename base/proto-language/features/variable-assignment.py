def update_score() -> int:
    score = 10
    score = score + 15
    score = 40
    return score


final_score = update_score()
assert final_score == 40
print(final_score)
