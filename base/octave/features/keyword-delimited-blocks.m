function label = classifySign(n)
  if (n > 0)
    label = "positive";
  elseif (n < 0)
    label = "negative";
  else
    label = "zero";
  endif
endfunction

printf("%s %s %s\n", classifySign(5), classifySign(-2), classifySign(0));
