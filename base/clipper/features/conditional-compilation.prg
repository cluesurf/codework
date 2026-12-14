FUNCTION PlatformSep()
#ifdef __PLATFORM__WINDOWS
   RETURN "\\"
#else
   RETURN "/"
#endif

PROCEDURE Main()
   ? PlatformSep()
   RETURN
