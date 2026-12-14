struct User {
	id   int
	name string
}

fn field_names[T]() []string {
	mut names := []string{}
	$for field in T.fields {
		names << field.name
	}
	return names
}

fn main() {
	names := field_names[User]()
	println('${names} (count=${names.len})')
}
