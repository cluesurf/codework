function resolveTimeout(timeout) {
  return timeout ?? 30
}

console.log(resolveTimeout(null))
console.log(resolveTimeout(0))
console.log(resolveTimeout(10))
