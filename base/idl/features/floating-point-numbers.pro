FUNCTION circle_area, radius
  COMPILE_OPT idl2
  RETURN, !DPI * radius * radius
END

!EXCEPT = 0
pos_inf = 1.0D / 0.0D
nan_val = 0.0D / 0.0D

PRINT, circle_area(2.5D)
PRINT, FINITE(pos_inf, /INFINITY)
PRINT, FINITE(nan_val, /NAN)
END
