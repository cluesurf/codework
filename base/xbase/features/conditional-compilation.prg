FUNCTION PlatformSep()
#ifdef __PLATFORM__WINDOWS
   RETURN e"\\"
#else
   RETURN "/"
#endif
