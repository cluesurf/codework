// WebIDL distinguishes overloads by argument count and distinguishable types
[Exposed=(Window, Worker)]
interface ValueDescriber {
  DOMString describe(long value);
  DOMString describe(DOMString value);
  DOMString describe(long first, long second);
};
