interface Greeter {
	greet(name string) string
}

struct FriendlyGreeter {}

fn (greeter FriendlyGreeter) greet(name string) string {
	return 'Hello, ${name}!'
}

fn welcome(greeter Greeter, name string) string {
	return greeter.greet(name)
}

fn main() {
	println(welcome(FriendlyGreeter{}, 'Ada'))
}
