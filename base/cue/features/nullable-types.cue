// string | null forces explicit null handling before computing string length.
#FindNick: {
	id:   int
	nick: string | null
	if id == 1 {
		nick: "ada"
	}
	if id != 1 {
		nick: null
	}
}

#NickLength: {
	id: int
	let target = id
	let found = (#FindNick & {id: target}).nick
	length: int
	if found != null {
		length: len(found)
	}
	if found == null {
		length: 0
	}
}

adaLen:     (#NickLength & {id: 1}).length // 3
missingLen: (#NickLength & {id: 9}).length // 0
