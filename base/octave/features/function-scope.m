function out = pickLabel(flag)
  if (flag)
    label = "active";
  else
    label = "idle";
  endif
  out = label;
endfunction

printf("%s %s\n", pickLabel(true), pickLabel(false));
