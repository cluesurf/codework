fn join_two(
	first string,
	second string,
) string {
	return '${first}-${second}'
}

fn main() {
	colors := [
		'red',
		'green',
		'blue',
	]
	println(colors.len)
	println(join_two(
		'red',
		'blue',
	))
}
