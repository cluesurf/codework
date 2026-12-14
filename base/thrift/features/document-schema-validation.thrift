// Typed invoice schema enforcing required id and numeric line items
struct InvoiceItem {
  1: required double price,
  2: required i32 quantity = 1,
}

struct Invoice {
  1: required string id,
  2: required list<InvoiceItem> items,
}

service InvoiceValidator {
  bool validate(1: required Invoice invoice),
}
