// Untagged union type accepts either a long integer or a DOMString
[Exposed=(Window, Worker)]
interface IdentifierFormatter {
  DOMString formatId((long or DOMString) id);
};
