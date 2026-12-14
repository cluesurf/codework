// `typst watch main.typ` caches unchanged queries for module-a.typ
// and re-evaluates only invalidated queries when module-b.typ changes.
#import "module-a.typ": offset
#import "module-b.typ": compute

#assert.eq(compute(32, offset), 42)
Result: #compute(32, offset)
