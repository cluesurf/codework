@0xe97ea3c8dc90b3ee;

struct Invoice {
  id @0 :Text;
  items @1 :List(Float64);
}

enum ValidationError {
  missingId @0;
  emptyItems @1;
}

struct ValidationOutcome {
  union {
    valid @0 :Invoice;
    invalid @1 :ValidationError;
  }
}

interface InvoiceValidator {
  validate @0 (invoice :Invoice) -> (outcome :ValidationOutcome);
}

const validInvoice :Invoice = (id = "INV-1001", items = [19.99, 5.50]);
const missingIdInvoice :Invoice = (id = "", items = [19.99]);
