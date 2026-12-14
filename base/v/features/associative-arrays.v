fn lookup_updated_score(name string) int {
	mut scores := {
		'ada': 95
		'lin': 88
		'sam': 91
	}
	scores['lin'] = 92
	return scores[name]
}

fn main() {
	println(lookup_updated_score('lin'))
	println(lookup_updated_score('ada'))
}
