// Format deterministically into canonical V style with: v fmt -w formatter.v
fn greet(name string) string {
	return 'Hello, ${name}!'
}

fn main() {
	println(greet('Ada'))
}
