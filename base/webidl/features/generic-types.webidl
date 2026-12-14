// Built-in parameterized generic containers in WebIDL signatures
[Exposed=(Window, Worker)]
interface CollectionOps {
  long firstOrDefaultInt(sequence<long> items, long fallback);
  DOMString firstOrDefaultText(sequence<DOMString> items, DOMString fallback);
  Promise<FrozenArray<DOMString>> listKeys();
};
