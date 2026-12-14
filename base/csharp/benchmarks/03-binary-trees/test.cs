int requestedDepth = args.Length >= 1 ? int.Parse(args[0]) : 14;
Console.WriteLine(Code.RunTrees(requestedDepth));
return 0;
