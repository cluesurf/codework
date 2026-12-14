// Conditional if blocks emit matching struct or list entries while skipping other branches.
#RecordSign: {
	n: int
	log: [
		if n > 0 {"pos"},
		if n == 0 {"zero"},
		if n < 0 {"neg"},
	]
}

posLog:  (#RecordSign & {n: 4}).log  // ["pos"]
zeroLog: (#RecordSign & {n: 0}).log  // ["zero"]
negLog:  (#RecordSign & {n: -9}).log // ["neg"]
