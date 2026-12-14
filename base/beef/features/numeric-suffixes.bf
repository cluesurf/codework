using System;

namespace Demo;

class Program
{
    public static void Main()
    {
        uint8 small = 255;       // 1-byte unsigned integer
        let unsignedVal = 255U;  // native unsigned integer via U suffix
        let wide = 1000L;        // 64-bit signed integer via L suffix
        let ratio = 0.5f;        // 32-bit float via f suffix

        Console.WriteLine("{} {} {}", sizeof(decltype(small)), sizeof(decltype(wide)), sizeof(decltype(ratio)));
        Console.WriteLine("{} {} {} {}", small, unsignedVal, wide, ratio);
    }
}
