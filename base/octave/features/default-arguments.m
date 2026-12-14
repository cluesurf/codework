function msg = greet(name, punctuation = "!")
  msg = sprintf("Hello, %s%s", name, punctuation);
endfunction

disp(greet("Ada"));
disp(greet("Ada", "?"));
