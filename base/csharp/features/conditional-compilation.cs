using System;

static string PlatformSeparator()
{
#if WINDOWS
    return "\\";
#else
    return "/";
#endif
}

Console.WriteLine(PlatformSeparator());
