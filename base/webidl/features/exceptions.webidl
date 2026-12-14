// WebIDL specifies DOMException and [EnforceRange] input validation failures
[Exposed=(Window, Worker)]
interface PositiveParser {
  // Throws RangeError or DOMException when input is non-positive
  unsigned long parsePositive(DOMString text);
  unsigned long clampPositive([EnforceRange] unsigned long value);
  unsigned long parsePositiveOrFallback(DOMString text, optional unsigned long fallback = 0);
};
