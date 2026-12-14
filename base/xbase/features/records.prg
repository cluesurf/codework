#include "hbclass.ch"

CREATE CLASS Book
   VAR cTitle READONLY
   VAR nPages READONLY
   METHOD New( cTitle, nPages ) CONSTRUCTOR
   METHOD Summary()
ENDCLASS

METHOD New( cTitle, nPages ) CLASS Book
   ::cTitle := cTitle
   ::nPages := nPages
   RETURN Self

METHOD Summary() CLASS Book
   RETURN ::cTitle + " (" + LTrim( Str( ::nPages ) ) + " pages)"
