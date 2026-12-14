function log = record_sign(n, log)
  if (n > 0)
    log{end + 1} = "pos";
  elseif (n == 0)
    log{end + 1} = "zero";
  else
    log{end + 1} = "neg";
  endif
endfunction

entries = {};
entries = record_sign(5, entries);
entries = record_sign(0, entries);
entries = record_sign(-3, entries);
disp(entries);
