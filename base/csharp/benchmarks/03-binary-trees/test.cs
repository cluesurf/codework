if (args.Length < 1)
{
    Console.Error.WriteLine("Usage: program <max_depth>");
    return 1;
}

int requestedDepth = int.Parse(args[0]);
Console.WriteLine(Code.RunTrees(requestedDepth));
return 0;
