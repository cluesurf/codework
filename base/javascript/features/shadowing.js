const value = '42'
const parsed = Number.parseInt(value, 10)
let finalValue = 0

{
  const value = parsed
  const doubled = value * 2
  {
    const value = doubled
    finalValue = value
  }
}

console.log(finalValue, value)
