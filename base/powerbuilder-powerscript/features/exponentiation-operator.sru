public function string of_power_precedence ();
double ld_right = 2 ^ (3 ^ 2)
double ld_chained = 2 ^ 3 ^ 2
double ld_neg_base = -2 ^ 2
// PowerScript evaluates unary minus before ^ and chains ^ left-to-right
RETURN String(ld_right) + "," + String(ld_chained) + "," + String(ld_neg_base)
end function
