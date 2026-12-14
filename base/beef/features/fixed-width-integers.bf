using System;

namespace Demo;

class Program
{
    public static void Main()
    {
        int8 small = 127;
        uint16 port = 65535;
        int64 counter = 1'000'000'000'000L;

        Console.WriteLine("int8={} ({}B) uint16={} ({}B) int64={} ({}B)",
            small, sizeof(int8),
            port, sizeof(uint16),
            counter, sizeof(int64));
    }
}
