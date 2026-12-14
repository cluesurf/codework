fn http_label(code int) string {
	return match code {
		200 { 'ok' }
		404 { 'not_found' }
		500 { 'server_error' }
		else { 'other' }
	}
}

fn main() {
	println(http_label(200))
	println(http_label(404))
	println(http_label(418))
}
