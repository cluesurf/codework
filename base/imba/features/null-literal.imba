let nickname = null

def display_name value
	if value === null then "guest" else value

console.log(display_name(nickname), display_name(""), display_name("Ada"))
