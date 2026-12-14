PROCEDURE Main()
   ? AddFast( 19, 23 )  // Prints 42
   RETURN

#pragma BEGINDUMP
#include "hbapi.h"

HB_FUNC( ADDFAST )
{
   hb_retnl( hb_parnl( 1 ) + hb_parnl( 2 ) );
}
#pragma ENDDUMP
