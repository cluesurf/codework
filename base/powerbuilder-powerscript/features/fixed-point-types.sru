public function decimal of_money_math ();
decimal{2} ldc_first = 12.50
decimal{2} ldc_second = 3.75
decimal{2} ldc_sum = ldc_first + ldc_second
decimal{2} ldc_doubled = 10.00 * 2

IF ldc_sum < 0.00 OR ldc_sum > 1000.00 THEN RETURN 0.00
RETURN ldc_sum + ldc_doubled
end function
