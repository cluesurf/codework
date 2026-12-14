type UserId = int | string

fn format_id(id UserId) string {
	return match id {
		int { '#${id}' }
		string { '@${id}' }
	}
}

fn main() {
	println(format_id(42))
	println(format_id('ada'))
}
