fn embedded_version_text() string {
	asset := $embed_file('version.txt')
	return asset.to_string().trim_space()
}

fn main() {
	version := embedded_version_text()
	println('${version} (${version.len} bytes)')
}
