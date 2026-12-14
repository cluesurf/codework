using System;
using System.Collections;

namespace Demo;

class Program
{
    static void RecordSign(int n, List<StringView> log)
    {
        if (n > 0)
            log.Add("pos");
        else if (n == 0)
            log.Add("zero");
        else
            log.Add("neg");
    }

    public static void Main()
    {
        let log = scope List<StringView>();
        RecordSign(4, log);
        RecordSign(0, log);
        RecordSign(-9, log);
        Console.WriteLine("{}, {}, {}", log[0], log[1], log[2]); // pos, zero, neg
    }
}
