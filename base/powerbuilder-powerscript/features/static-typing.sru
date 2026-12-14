public function long of_line_total (long al_unit_price, long al_quantity);
RETURN al_unit_price * al_quantity
end function

long ll_total = of_line_total(15, 3)
