spec "invoice-schema" {
  version "0.1.0"
}

use "@specforge/schema"

type invoice "Root document requiring string id and one or more numeric items" {
  status verified
}

invariant invoice_structure "Invoice must carry non-empty id and numeric items" {
  status   verified
  rule     "required(invoice.id: string) && count(invoice.items: number) >= 1"

  verify unit "accepts valid invoice with id and numeric items"
  verify unit "rejects invoice missing id or containing non-numeric item"
}
