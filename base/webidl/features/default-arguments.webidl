// Optional parameter defaults directly in the WebIDL operation signature
[Exposed=(Window, Worker)]
interface Greeter {
  DOMString greet(DOMString name, optional DOMString punctuation = "!");
};
