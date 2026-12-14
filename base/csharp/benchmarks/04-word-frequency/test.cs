if (args.Length < 1)
{
    Console.Error.WriteLine("Usage: program <input_file> [top_n]");
    return 1;
}

byte[] data = File.ReadAllBytes(args[0]);
int topN = args.Length >= 2 ? Math.Max(0, int.Parse(args[1])) : 10;
Console.WriteLine(Code.WordFrequency(data, topN));
return 0;
