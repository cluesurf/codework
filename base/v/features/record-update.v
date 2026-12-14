struct Profile {
	name   string
	role   string
	active bool
}

fn main() {
	original := Profile{
		name: 'Ada'
		role: 'member'
		active: true
	}
	promoted := Profile{
		...original
		role: 'admin'
	}
	println('${promoted.name} ${promoted.role} ${promoted.active}')
	println(original.role)
}
