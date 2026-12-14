initialScores: {str:int} = {
    "ada": 95,
    "lin": 88,
    "sam": 91,
}

updatedScores: {str:int} = initialScores | {
    "lin": 92,
}

assert updatedScores["lin"] == 92
assert updatedScores["ada"] == 95
