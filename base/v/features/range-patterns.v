fn grade(score int) string {
	return match score {
		90...100 { 'A' }
		80...89 { 'B' }
		0...79 { 'C' }
		else { 'C' }
	}
}

fn main() {
	println(grade(95))
	println(grade(80))
	println(grade(65))
}
