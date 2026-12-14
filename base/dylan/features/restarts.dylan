define class <bad-cell> (<error>)
  constant slot raw-value, required-init-keyword: raw-value:;
end class;
define class <use-zero> (<restart>) end class;
define class <skip-entry> (<restart>) end class;

define function parse-row (entries :: <sequence>) => (out :: <stretchy-vector>)
  let result = make(<stretchy-vector>);
  for (item in entries)
    block ()
      if (instance?(item, <integer>)) add!(result, item)
      else signal(make(<bad-cell>, raw-value: item)) end;
    exception (r :: <use-zero>) add!(result, 0);
    exception (r :: <skip-entry>) #f;
    end block;
  end for;
  result
end function;

let handler <bad-cell> = method (c, next) signal(make(<use-zero>)) end;
parse-row(#[10, "oops", 30]); // #[10, 0, 30]
