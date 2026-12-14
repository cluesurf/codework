FUNCTION CircleArea( nRadius )
   RETURN 3.141592653589793 * nRadius * nRadius

PROCEDURE Main()
   LOCAL nArea := CircleArea( 2.5 )
   LOCAL nZero := 0.0
   ? Str( nArea, 18, 15 )  // 19.634954084936208
   // Division by zero yields 0 in standard Clipper/Harbour or traps
   ? IIF( nZero == 0.0, "Inf/NaN guarded", 1.0 / nZero )
   RETURN
