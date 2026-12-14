import List::*;

function List#(String) record_sign(Int#(32) n, List#(String) log);
    if (n > 0) begin
        return append(log, cons("pos", nil));
    end else if (n == 0) begin
        return append(log, cons("zero", nil));
    end else begin
        return append(log, cons("neg", nil));
    end
endfunction
