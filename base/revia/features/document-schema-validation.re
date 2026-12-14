re 0.1 compact
unit @invoices

schema @Invoice = record {
  id: text.utf8(min_length: 1),
  items: list<float64>(min_items: 1)
}

fn @check_invoices() -> (bool, bool) {
  %valid = schema.validate(@Invoice, { id: "INV-100", items: [12.5, 4.0] })
  %invalid = schema.validate(@Invoice, { id: "", items: ["bad"] })
  return (result.is_ok(%valid), result.is_ok(%invalid))
}
