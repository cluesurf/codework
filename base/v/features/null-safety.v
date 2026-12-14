fn find_city(code string) ?string {
	if code == 'BKY' {
		return 'Berkeley'
	}
	return none
}

fn city_or_unknown(code string) string {
	return find_city(code) or { 'unknown' }
}

fn main() {
	println(city_or_unknown('BKY'))
	println(city_or_unknown('ZZZ'))
}
