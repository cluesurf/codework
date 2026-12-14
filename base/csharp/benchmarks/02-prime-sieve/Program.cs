if (args.Length < 1)
{
    Console.Error.WriteLine("Usage: program <limit>");
    return 1;
}

int limit = int.Parse(args[0]);
if (limit < 2)
{
    Console.WriteLine("0 0 0");
    return 0;
}

var isComposite = new bool[limit + 1];
for (int p = 2; (long)p * p <= limit; p++)
{
    if (!isComposite[p])
    {
        for (int m = p * p; m <= limit; m += p)
        {
            isComposite[m] = true;
        }
    }
}

int count = 0;
int lastPrime = 0;
long sum = 0;
for (int i = 2; i <= limit; i++)
{
    if (!isComposite[i])
    {
        count++;
        lastPrime = i;
        sum += i;
    }
}

Console.WriteLine($"{count} {lastPrime} {sum}");
return 0;
