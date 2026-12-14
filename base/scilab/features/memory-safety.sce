// Scilab enforces value semantics and deterministic reference counting without raw pointers
function total = sumSlice(slice)
    total = sum(slice);
endfunction

values = [10, 20, 30, 40];
sliceSum = sumSlice(values(2:3)); // 50
values($ + 1) = 50;
disp([sliceSum, sum(values)]); // 50  150
