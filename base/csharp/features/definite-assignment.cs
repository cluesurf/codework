using System;

static string ClassifyScore(int score)
{
    string status;
    if (score >= 50)
    {
        status = "high";
    }
    else
    {
        status = "low";
    }
    // Omitting the else assignment triggers CS0165 before reading status.
    return status;
}

Console.WriteLine(ClassifyScore(72));
Console.WriteLine(ClassifyScore(30));
