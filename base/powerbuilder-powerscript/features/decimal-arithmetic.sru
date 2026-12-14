public function boolean of_exact_decimal ();
decimal ldc_a = 0.1
decimal ldc_b = 0.2
decimal ldc_sum = ldc_a + ldc_b
decimal ldc_price = 19.99 * 3

RETURN (ldc_sum = 0.3) AND (ldc_price = 59.97)
end function
