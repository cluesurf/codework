function message = greet(name, punctuation)
    if argn(2) < 2 then
        punctuation = "!";
    end
    message = "Hello, " + name + punctuation;
endfunction

disp(greet("Ada"));      // "Hello, Ada!"
disp(greet("Ada", "?")); // "Hello, Ada?"
