define constant $ready-tag = "ready";

define generic accept-only-ready (tag) => (ok :: <boolean>);

define method accept-only-ready (tag == $ready-tag) => (ok :: <boolean>)
  #t
end method;

accept-only-ready($ready-tag); // #t
// accept-only-ready("pending") fails dispatch against singleton($ready-tag)
