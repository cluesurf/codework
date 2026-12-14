typeclass Printable#(type a);
    function Fmt render(a x);
endtypeclass

instance Printable#(Int#(32));
    function Fmt render(Int#(32) x) = $format("%0d", x);
endinstance

instance Printable#(Bool);
    function Fmt render(Bool b) = b ? $format("True") : $format("False");
endinstance

function Fmt formatPair(a left, b right) provisos (Printable#(a), Printable#(b));
    return $format("(", render(left), ", ", render(right), ")");
endfunction
