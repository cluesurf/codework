schema Invoice:
    id: str
    items: [float | int]
    check:
        len(id) > 0, "invoice id is required"
        len(items) >= 1, "invoice must contain at least one numeric item"

validInvoice = Invoice {
    id = "INV-1001"
    items = [19.5, 42.0]
}

assert validInvoice.id == "INV-1001"
assert len(validInvoice.items) == 2
# Invoice { id = "", items = [] }  # schema validation error
