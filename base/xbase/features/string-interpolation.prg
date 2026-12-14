FUNCTION FormatStatus( cName, nUnreadCount )
   RETURN hb_StrFormat( "Hello, %s (%d unread)", cName, nUnreadCount )

PROCEDURE Main()
   ? FormatStatus( "Ada", 3 )  // Hello, Ada (3 unread)
   RETURN
