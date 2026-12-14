using System;

namespace Demo;

class Program
{
    static void JoinTwo(
        StringView first,
        StringView second,
        String outJoined,
    )
    {
        outJoined.AppendF("{}-{}", first, second);
    }

    public static void Main()
    {
        StringView[3] colors = .(
            "red",
            "green",
            "blue",
        );

        let joined = scope String();
        JoinTwo(colors[0], colors[2], joined,);
        Console.WriteLine("{} {}", colors.Count, joined); // 3 red-blue
    }
}
