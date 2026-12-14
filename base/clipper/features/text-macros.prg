#define MAX_VALUE( a, b ) IIf( ( a ) > ( b ), ( a ), ( b ) )

PROCEDURE Main()
   LOCAL nFirst := MAX_VALUE( 10, 25 )
   LOCAL nSecond := MAX_VALUE( 3 + 4, 6 )

   ? nFirst, nSecond // 25 7
   RETURN
