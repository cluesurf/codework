// Underscore (_) is CUE's universal top type accepting any value in the lattice.
#DescribeAny: {
	value: _
	text:  "\(value)"
}

fromInt:    (#DescribeAny & {value: 42}).text   // "42"
fromString: (#DescribeAny & {value: "ok"}).text // "ok"
fromBool:   (#DescribeAny & {value: true}).text // "true"
