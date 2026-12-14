module demo.DocComments

----
Doubles the supplied numeric value.

- `n`: input number
- returns: `2 * n`
----
function double = |n| -> 2 * n

function main = |args| {
  println(double(6))
}
