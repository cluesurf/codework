define function record-sign (n :: <integer>, log :: <stretchy-vector>) => ()
  if (n > 0)
    add!(log, "pos");
  elseif (n = 0)
    add!(log, "zero");
  else
    add!(log, "neg");
  end if;
end function;

let entries = make(<stretchy-vector>);
record-sign(-3, entries); // #["neg"]
