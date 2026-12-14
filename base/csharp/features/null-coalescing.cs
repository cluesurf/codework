using System;

static int ResolveTimeout(int? configured) => configured ?? 30;

Console.WriteLine(ResolveTimeout(null));
Console.WriteLine(ResolveTimeout(0));
Console.WriteLine(ResolveTimeout(10));
