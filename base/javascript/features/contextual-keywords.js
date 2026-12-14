function contextualDemo(value) {
  const get = value * 2
  const box = {
    get result() {
      return get
    },
  }
  return box.result
}

console.log(contextualDemo(5))
