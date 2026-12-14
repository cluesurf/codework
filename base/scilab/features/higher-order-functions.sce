function result = applyTwice(fn, value)
    result = fn(fn(value));
endfunction

function y = addThree(x)
    y = x + 3;
endfunction

disp(applyTwice(addThree, 4)); // 10
