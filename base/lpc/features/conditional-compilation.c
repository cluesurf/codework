string platform_sep() {
#ifdef __WIN32__
  return "\\";
#else
  return "/";
#endif
}
