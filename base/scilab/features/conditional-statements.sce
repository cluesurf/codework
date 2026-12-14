function log = record_sign(n, log)
    if n > 0 then
        log($ + 1) = "pos";
    elseif n == 0 then
        log($ + 1) = "zero";
    else
        log($ + 1) = "neg";
    end
endfunction

entries = [];
entries = record_sign(5, entries);
entries = record_sign(0, entries);
entries = record_sign(-2, entries);
disp(entries);
