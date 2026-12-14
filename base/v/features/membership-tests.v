fn is_allowed_role(role string) bool {
	return role in ['admin', 'editor', 'viewer']
}

fn main() {
	println(is_allowed_role('editor'))
	println(is_allowed_role('guest'))
}
