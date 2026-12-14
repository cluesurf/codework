define class <base> (<object>) end class;
define class <left> (<base>) end class;
define class <right> (<base>) end class;
define class <child> (<left>, <right>) end class;

define generic origin (x :: <base>) => (name :: <string>);
define method origin (x :: <base>) => (name :: <string>) "Base" end;
define method origin (x :: <right>) => (name :: <string>) "Right" end;
define method origin (x :: <left>) => (name :: <string>) next-method() end;

// C3 linearization: #(<child>, <left>, <right>, <base>, <object>)
all-superclasses(<child>);
origin(make(<child>)); // "Right"
