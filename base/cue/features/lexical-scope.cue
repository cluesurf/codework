// let bindings resolve strictly from their enclosing lexical definition scope.
let base = 10

#AddBase: {
	x:      int
	result: x + base
}

caller: {
	let base = 100
	fromOuter: (#AddBase & {x: 5}).result // 15 (uses outer base = 10)
	localBase: base                       // 100
}
