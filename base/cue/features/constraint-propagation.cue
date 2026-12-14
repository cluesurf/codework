// Comprehensions propagate transitive constraints across a monotonic CUE store.
#OrderStore: {
	direct: [string]: [string]: bool
	store: {
		for x, row in direct {
			(x): {
				for y, xy in row if xy {
					(y): true
				}
				for y, xy in row if xy
				for z, yz in direct[y] if yz {
					(z): true
				}
			}
		}
	}
}

order: #OrderStore & {
	direct: {
		a: {b: true}
		b: {c: true}
		c: {}
	}
}

// Retains a<=b and b<=c while propagating the implied constraint a<=c.
hasAB: order.store.a.b // true
hasBC: order.store.b.c // true
hasAC: order.store.a.c // true
