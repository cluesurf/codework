#let make-node(label, children) = (
  label: label,
  children: children,
)

#let left = make-node("a", (1, 2))
#let right = make-node("a", (1, 2))
#let different = make-node("a", (1, 3))

#assert.eq(left == right, true)
#assert.eq(left == different, false)
