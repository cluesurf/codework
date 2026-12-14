apply-twice = (fn, value) -> fn fn value

result = apply-twice ((x) -> x + 3), 4
console.log result
