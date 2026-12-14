using System;

static string Classify(int temperature)
{
    string tier = temperature >= 30 ? "hot" : temperature >= 15 ? "mild" : "cold";
    return tier;
}

Console.WriteLine(Classify(32));
Console.WriteLine(Classify(20));
Console.WriteLine(Classify(5));
