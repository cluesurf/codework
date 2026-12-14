define class <asteroid> (<object>) end class;
define class <ship> (<object>) end class;

define generic collide (a :: <object>, b :: <object>) => (outcome :: <string>);

define method collide (a :: <asteroid>, b :: <ship>) => (o :: <string>)
  "hull impact"
end method;

define method collide (a :: <ship>, b :: <ship>) => (o :: <string>)
  "docking"
end method;

define method collide (a :: <asteroid>, b :: <asteroid>) => (o :: <string>)
  "shatter"
end method;

collide(make(<asteroid>), make(<ship>)); // "hull impact"
