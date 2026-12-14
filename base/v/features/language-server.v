// v-analyzer (the V Language Server) provides hover signatures and go-to-definition for greet.
pub fn greet(name string) string {
	return 'Hello, ${name}!'
}

fn main() {
	println(greet('Ada'))
}
