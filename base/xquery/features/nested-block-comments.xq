xquery version "3.1";

declare function local:active-value() as xs:integer {
  (: outer block comment
     (: inner disabled expression: 100 + 200 :)
     still safely inside the outer comment :)
  42
};

local:active-value()
