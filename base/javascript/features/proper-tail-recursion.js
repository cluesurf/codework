// Only JavaScriptCore implements ES2015 PTC; a trampoline keeps O(1) stack everywhere.
function trampoline(thunk) {
  let next = thunk
  while (typeof next === 'function') {
    next = next()
  }
  return next
}

function sumTo(limit, accumulator = 0) {
  const step = (current, total) =>
    current === 0 ? total : () => step(current - 1, total + current)
  return trampoline(() => step(limit, accumulator))
}

console.log(sumTo(100000, 0))
