// Required dictionary fields enforce structural validation on input objects
dictionary InvoiceDocument {
  required DOMString id;
  required sequence<double> items;
};

[Exposed=(Window, Worker)]
interface InvoiceValidator {
  boolean validate(InvoiceDocument invoice);
};
