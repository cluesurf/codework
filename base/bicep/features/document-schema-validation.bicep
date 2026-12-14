@sealed()
type Invoice = {
  @minLength(1)
  id: string
  @minLength(1)
  items: int[]
}

param invoice Invoice = {
  id: 'INV-1001'
  items: [10, 25, 40]
}

assert nonEmptyItems = length(invoice.items) > 0
output validatedInvoice Invoice = invoice
