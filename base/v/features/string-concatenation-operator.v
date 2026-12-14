fn concat_name(first string, last string) string {
	return first + ' ' + last
}

fn main() {
	first := 'Ada'
	last := 'Lovelace'
	full_name := first + ' ' + last
	println(full_name)
	println(concat_name('Ada', 'Lovelace'))
	println('v' + '2')
}
