// Interface mixin shares tag(text) across unrelated interfaces
interface mixin Timestamped {
  DOMString tag(DOMString text);
};

[Exposed=Window]
interface Note {
  readonly attribute DOMString body;
};
Note includes Timestamped;

[Exposed=Window]
interface Alert {
  readonly attribute DOMString message;
};
Alert includes Timestamped;
