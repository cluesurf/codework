int limit = args.Length >= 1 ? int.Parse(args[0]) : 1000000;
SieveResult res = Code.Sieve(limit);
Console.WriteLine($"{res.Count} {res.LastPrime} {res.Sum}");
return 0;
