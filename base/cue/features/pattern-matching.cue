// Constrained disjunction branches classify numeric score ranges exhaustively.
#ClassifyScore: {
	score: 100
	label: "perfect"
} | {
	score: int & >=80 & <=99
	label: "strong"
} | {
	score: int & >=60 & <=79
	label: "passing"
} | {
	score: int & <60
	label: "retry"
}

perfect: (#ClassifyScore & {score: 100}).label // "perfect"
strong:  (#ClassifyScore & {score: 88}).label  // "strong"
passing: (#ClassifyScore & {score: 65}).label  // "passing"
retry:   (#ClassifyScore & {score: 42}).label  // "retry"
