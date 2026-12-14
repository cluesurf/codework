if (args.Length < 1)
{
    Console.Error.WriteLine("Usage: program <limit>");
    return 1;
}

int limit = int.Parse(args[0]);
SieveResult res = Code.Sieve(limit);
Console.WriteLine($"{res.Count} {res.LastPrime} {res.Sum}");
return 0;
