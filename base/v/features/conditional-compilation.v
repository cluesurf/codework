fn platform_sep() string {
	$if windows {
		return '\\'
	} $else {
		return '/'
	}
}

fn main() {
	println(platform_sep())
}
