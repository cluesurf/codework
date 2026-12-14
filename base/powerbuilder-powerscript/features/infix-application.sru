public function boolean of_divides (long al_a, long al_b);
RETURN Mod(al_b, al_a) = 0
end function

// Infix relational and arithmetic operators paired with the binary check
boolean lb_direct = (Mod(12, 3) = 0)
boolean lb_result = of_divides(3, 12)
