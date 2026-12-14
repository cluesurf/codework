using System;

static int CountLongWords(string[] words)
{
    int count = 0;
    foreach (string word in words)
    {
        int length;
        if ((length = word.Length) > 3)
        {
            count += length > 0 ? 1 : 0;
        }
    }
    return count;
}

Console.WriteLine(CountLongWords(["cat", "apple", "dog", "banana"]));
Console.WriteLine(CountLongWords(["a", "to", "be"]));
