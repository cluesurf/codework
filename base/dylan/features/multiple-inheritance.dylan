define class <printable> (<object>) end class;
define method print-label (x :: <printable>) => (s :: <string>) "label" end;

define class <serializable> (<object>) end class;
define method to-bytes (x :: <serializable>) => (b :: <vector>) #[1, 2] end;

define class <document> (<printable>, <serializable>) end class;

let doc = make(<document>);
values(print-label(doc), to-bytes(doc)); // "label", #[1, 2]
