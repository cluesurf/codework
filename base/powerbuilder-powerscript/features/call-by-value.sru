public function long of_add_ten_locally (value long al_amount);
al_amount = al_amount + 10
RETURN al_amount
end function

long ll_price = 50
long ll_adjusted = of_add_ten_locally(ll_price)
// ll_adjusted is 60 while ll_price remains 50
