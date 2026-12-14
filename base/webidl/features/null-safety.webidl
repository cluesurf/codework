// Explicit nullable DOMString? vs non-null DOMString return contracts
[Exposed=(Window, Worker)]
interface CityDirectory {
  DOMString? findCity(DOMString code);
  DOMString resolveCity(DOMString code, optional DOMString fallback = "unknown");
};
