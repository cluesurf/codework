function b middle(Tuple3#(a, b, c) triple);
    case (triple) matches
        { .*, .y, .* }: return y;
    endcase
endfunction
