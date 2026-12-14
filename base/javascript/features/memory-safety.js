function sumSlice(values) {
  return values.reduce((total, value) => total + value, 0)
}

// Managed bounds-checked storage prevents out-of-bounds reads and dangling pointers.
const owned = [2, 4, 6]
const total = sumSlice(owned.slice())
owned.push(8)

console.log(total, owned.length)
