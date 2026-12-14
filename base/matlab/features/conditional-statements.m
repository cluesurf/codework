% if / elseif / else executes only the first matching branch
log = string.empty;
log = record_sign(4, log);
log = record_sign(0, log);
log = record_sign(-9, log);
assert(isequal(log, ["pos", "zero", "neg"]));

function log = record_sign(n, log)
    if n > 0
        log(end + 1) = "pos";
    elseif n == 0
        log(end + 1) = "zero";
    else
        log(end + 1) = "neg";
    end
end
