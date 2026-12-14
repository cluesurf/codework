// var declares a mutable binding that accepts subsequent assignments
def run_score() -> int:
    var score = 10
    score = score + 15
    score = 40
    return score

print(run_score())
