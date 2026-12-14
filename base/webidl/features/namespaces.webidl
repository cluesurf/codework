// Separate namespaces qualify identically named operations cleanly
[Exposed=(Window, Worker)]
namespace csv {
  DOMString format(sequence<DOMString> fields);
};

[Exposed=(Window, Worker)]
namespace tsv {
  DOMString format(sequence<DOMString> fields);
};
