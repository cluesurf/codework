#include "hbclass.ch"

CREATE CLASS Rectangle
   VAR nWidth
   VAR nHeight
   VAR nArea
   METHOD New( nWidth, nHeight ) CONSTRUCTOR
ENDCLASS

METHOD New( nWidth, nHeight ) CLASS Rectangle
   IF nWidth <= 0 .OR. nHeight <= 0
      Throw( ErrorNew( "RECT", 1003, "Dimensions must be positive" ) )
   ENDIF
   ::nWidth  := nWidth
   ::nHeight := nHeight
   ::nArea   := nWidth * nHeight
   RETURN Self
