define class <low-disk-condition> (<condition>)
  constant slot free-megabytes :: <integer>, required-init-keyword: free-megabytes:;
end class;

define function check-disk (mb :: <integer>) => (status :: <string>)
  signal(make(<low-disk-condition>, free-megabytes: mb));
  "continued"
end function;

let warnings = make(<stretchy-vector>);
let handler <low-disk-condition> =
  method (cond, next-handler)
    add!(warnings, concatenate("warn: ", integer-to-string(cond.free-megabytes)));
  end method;
check-disk(12); // returns "continued" while warnings holds #["warn: 12"]
