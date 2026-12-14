def update_score():
    score = 10
    score = score + 15
    assert score == 25
    score = 40
    return score


final_score = update_score()
assert final_score == 40
print(final_score)
