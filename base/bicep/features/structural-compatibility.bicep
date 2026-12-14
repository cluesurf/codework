type Labeled = {
  label: string
  *: any
}

type Product = {
  label: string
  price: int
}

func readLabel(item Labeled) string => item.label

var tea Product = { label: 'Tea', price: 5 }
output productLabel string = readLabel(tea)
