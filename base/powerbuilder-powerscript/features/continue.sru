public function long of_sum_positives ();
long ll_items[] = {3, -1, 4, -2, 5}
long ll_i, ll_total = 0

FOR ll_i = 1 TO UpperBound(ll_items)
    IF ll_items[ll_i] < 0 THEN CONTINUE
    ll_total += ll_items[ll_i]
NEXT
RETURN ll_total
end function
