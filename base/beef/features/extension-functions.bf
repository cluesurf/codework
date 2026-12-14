using System;
using System.Collections;

namespace Demo;

extension StringView
{
    public void Words(List<StringView> outWords)
    {
        for (let part in this.Split(' '))
        {
            if (part.Length > 0)
                outWords.Add(part);
        }
    }
}

class Program
{
    public static void Main()
    {
        let words = scope List<StringView>();
        StringView("alpha beta gamma").Words(words);
        Console.WriteLine("{} [{}, {}, {}]", words.Count, words[0], words[1], words[2]);
    }
}
