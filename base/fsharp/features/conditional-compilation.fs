let platformSep () =
#if WINDOWS
    "\\"
#else
    "/"
#endif

printfn "%s" (platformSep ())
