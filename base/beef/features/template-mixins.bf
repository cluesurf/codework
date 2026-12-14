using System;

namespace Demo;

static class GreetMixin<T>
{
    public static mixin ReadTag()
    {
        tag
    }
}

struct Card
{
    public StringView tag;

    public this(StringView tag)
    {
        this.tag = tag;
    }

    public StringView Label()
    {
        return GreetMixin<Self>.ReadTag!();
    }
}

class Program
{
    public static void Main()
    {
        let card = Card("gold");
        Console.WriteLine(card.Label()); // gold
    }
}
