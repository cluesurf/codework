// CUE structs index values by string keys via [string]: T constraints.
baseScores: [string]: int
baseScores: {
	ada: 95
	lin: 88
	sam: 91
}

updatedScores: {
	for key, score in baseScores if key != "lin" {
		(key): score
	}
	lin: 92
}

linScore: updatedScores["lin"] // 92
adaScore: updatedScores["ada"] // 95
