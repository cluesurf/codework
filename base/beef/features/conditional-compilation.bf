using System;

namespace Demo;

class Program
{
    static StringView PlatformSep()
    {
#if BF_PLATFORM_WINDOWS
        return "\\";
#else
        return "/";
#endif
    }

    public static void Main()
    {
        Console.WriteLine(PlatformSep());
    }
}
