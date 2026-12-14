let NonEmptyArray = std.contract.from_predicate (fun items =>
  std.is_array items && std.array.length items >= 1
)
in
let InvoiceSchema = {
  id | String,
  items | Array Number | NonEmptyArray,
}
in
let valid_invoice | InvoiceSchema = {
  id = "INV-1001",
  items = [12.5, 30.0],
}
in
{
  invoice = valid_invoice,
  # Applying InvoiceSchema to { items = ["bad"] } fails contract validation.
}
