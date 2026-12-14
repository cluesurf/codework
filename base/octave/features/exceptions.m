function n = parsePositive(text)
  n = str2double(text);
  if (isnan(n) || n <= 0)
    error("expected positive number");
  endif
endfunction

function out = safeParse(text)
  try
    out = parsePositive(text);
  catch
    out = 0;
  end_try_catch
endfunction

printf("%d %d\n", safeParse("-4"), safeParse("12"));
