#include "hbdyn.ch"

PROCEDURE Main()
   LOCAL pLib := hb_libLoad( "libc.so.6" )
   LOCAL aAbs := { "abs", pLib, HB_DYN_CALLCONV_CDECL, HB_DYN_CTYPE_INT, HB_DYN_CTYPE_INT }

   ? hb_dynCall( aAbs, -42 )  // Prints 42
   ? hb_dynCall( aAbs, 17 )   // Prints 17
   hb_libFree( pLib )
   RETURN
