// Nullable fields use string | null and require an explicit null check before resolving.
#FindCity: {
	code: string
	city: string | null
	if code == "BKY" {
		city: "Berkeley"
	}
	if code != "BKY" {
		city: null
	}
}

#CityOrUnknown: {
	code: string
	let target = code
	let found = (#FindCity & {code: target}).city
	city: string
	if found != null {
		city: found
	}
	if found == null {
		city: "unknown"
	}
}

berkeley: (#CityOrUnknown & {code: "BKY"}).city // "Berkeley"
unknown:  (#CityOrUnknown & {code: "ZZZ"}).city // "unknown"
