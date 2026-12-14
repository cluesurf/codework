#version 3.7;
#ifdef (TARGET_WINDOWS)
  #declare PlatformSep = "\\";
#else
  #declare PlatformSep = "/";
#end
#debug concat(PlatformSep, "\n")
