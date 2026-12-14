import assert from 'node:assert/strict'

function positiveRatio(numerator, denominator) {
  assert.ok(denominator > 0, 'denominator must be positive')
  return numerator / denominator
}

console.log(positiveRatio(10, 2))

try {
  positiveRatio(10, 0)
} catch (error) {
  console.log(error.code, error.message)
}
