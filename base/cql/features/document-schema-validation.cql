typeside Ty = literal { imports sql }

schema InvoiceSchema = literal : Ty {
  entities Invoice Item
  foreign_keys parent : Item -> Invoice
  attributes
    invoiceId : Invoice -> Varchar
    amount : Item -> Integer
}

constraints ValidInvoice = literal : InvoiceSchema {
  forall inv:Invoice -> exists it:Item where it.parent = inv
}

instance SampleInvoice = literal : InvoiceSchema {
  generators inv1 : Invoice item1 : Item
  equations item1.parent = inv1 inv1.invoiceId = "INV-1" item1.amount = 42
}

command verify = check ValidInvoice SampleInvoice
