public function double of_circle_area (double ad_radius);
RETURN 3.141592653589793 * ad_radius * ad_radius
end function

public function string of_float_probe ();
double ld_area = of_circle_area(2.5)
TRY
    double ld_zero = 0.0
    double ld_inf = 1.0 / ld_zero
    RETURN String(ld_area) + ":" + String(ld_inf)
CATCH (DivideByZeroError le_err)
    RETURN String(ld_area) + ":div-by-zero-trapped"
END TRY
end function
