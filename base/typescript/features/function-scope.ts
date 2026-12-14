function pickLabel(flag: boolean): string | undefined {
  if (flag) {
    var label = 'ready'
  }
  return label
}

console.log(pickLabel(true))
console.log(pickLabel(false))
