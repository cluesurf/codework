def resolveTimeout setting
	setting ?? 30

console.log(resolveTimeout(0), resolveTimeout(null), resolveTimeout(undefined))
