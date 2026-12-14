// Transpile V to readable C (`v -o greet.c source-to-source-transpilation.v`)
// or JavaScript (`v -b js -o greet.js source-to-source-transpilation.v`).
pub fn greet(name string) string {
	return 'Hello, ${name}!'
}

fn main() {
	println(greet('Ada'))
}
