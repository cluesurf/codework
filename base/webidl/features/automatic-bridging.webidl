// WebIDL type conversions automatically bridge JS strings to native engine types
[Exposed=(Window, Worker)]
interface NativeStringBridge {
  unsigned long measureLength(DOMString text);
  USVString normalizeText(USVString text);
};
