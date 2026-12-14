using System;

Console.WriteLine(LexicalDemo.CallWithShadow());

static class LexicalDemo
{
    private const int BaseOffset = 10;

    private static int AddBase(int value) => value + BaseOffset;

    public static int CallWithShadow()
    {
        int BaseOffset = 100;
        _ = BaseOffset;
        return AddBase(5);
    }
}
