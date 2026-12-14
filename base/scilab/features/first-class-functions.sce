function y = addOne(x)
    y = x + 1;
endfunction

function y = square(x)
    y = x * x;
endfunction

ops = list(addOne, square);
value = 3;
for k = 1:length(ops)
    fn = ops(k);
    value = fn(value);
end
disp(value); // 16
