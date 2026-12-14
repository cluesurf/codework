#define TARGET_WINDOWS

string PlatformSeparator() {
#ifdef TARGET_WINDOWS
   return "\\";
#else
   return "/";
#endif
}

void OnStart() {
   Print(PlatformSeparator());
}
