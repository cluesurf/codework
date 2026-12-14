#define MAX_VALUE( a, b ) ( IIF( (a) > (b), (a), (b) ) )

PROCEDURE Main()
   ? MAX_VALUE( 10, 25 )     // Prints 25
   ? MAX_VALUE( 3 + 4, 6 )   // Prints 7
   RETURN
