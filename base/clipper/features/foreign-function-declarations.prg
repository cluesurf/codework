EXTERNAL C_Abs

PROCEDURE Main()
   ? C_Abs( -42 ), C_Abs( 17 ) // 42 17
   RETURN

#pragma BEGINDUMP
#include <stdlib.h>
#include "hbapi.h"
HB_FUNC( C_ABS )
{
   hb_retni( abs( hb_parni( 1 ) ) );
}
#pragma ENDDUMP
