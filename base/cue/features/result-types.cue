// Tagged struct disjunctions model explicit Ok / Err results without throwing exceptions.
import "strconv"

#PortResult: {
	ok:    true
	value: int & >=1 & <=65535
} | {
	ok:    false
	error: string
}

#ParsePort: {
	text:   string
	result: #PortResult
	if text =~ "^[0-9]+$" {
		let parsed = strconv.Atoi(text)
		if parsed >= 1 && parsed <= 65535 {
			result: {ok: true, value: parsed}
		}
		if parsed < 1 || parsed > 65535 {
			result: {ok: false, error: "out of range"}
		}
	}
	if text !~ "^[0-9]+$" {
		result: {ok: false, error: "invalid port"}
	}
}

validPort:   (#ParsePort & {text: "8080"}).result // {ok: true, value: 8080}
outOfRange:  (#ParsePort & {text: "0"}).result    // {ok: false, error: "out of range"}
invalidText: (#ParsePort & {text: "abc"}).result  // {ok: false, error: "invalid port"}
