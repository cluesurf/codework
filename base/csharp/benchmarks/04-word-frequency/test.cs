if (args.Length < 2)
{
    Console.Error.WriteLine("Usage: program <input_file> <top_n>");
    return 1;
}

byte[] data = File.ReadAllBytes(args[0]);
int topN = int.Parse(args[1]);
Console.WriteLine(Code.WordFrequency(data, topN));
return 0;
