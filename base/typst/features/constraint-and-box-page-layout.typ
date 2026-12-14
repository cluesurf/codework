#let layout-row(label, price) = box(
  width: 200pt,
  [
    #label#h(1fr)#price
  ],
)

#layout-row("Item", "$12")
