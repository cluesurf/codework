fn find_nick(id int) ?string {
	if id == 1 {
		return 'ada'
	}
	return none
}

fn nick_length(id int) int {
	if nick := find_nick(id) {
		return nick.len
	}
	return 0
}

fn main() {
	println(nick_length(1))
	println(nick_length(9))
}
