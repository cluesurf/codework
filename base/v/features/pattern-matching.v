fn classify_score(score int) string {
	return match score {
		100 { 'perfect' }
		80...99 { 'strong' }
		60...79 { 'passing' }
		else { 'retry' }
	}
}

fn main() {
	for score in [100, 88, 65, 42] {
		println('${score} -> ${classify_score(score)}')
	}
}
