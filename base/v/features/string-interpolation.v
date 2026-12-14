fn format_status(name string, unread_count int) string {
	return 'Hello, ${name} (${unread_count} unread)'
}

fn main() {
	println(format_status('Ada', 3))
}
