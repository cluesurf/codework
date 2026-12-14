using System;

static TMiddle Middle<TFirst, TMiddle, TThird>((TFirst, TMiddle, TThird) triple) =>
    triple switch
    {
        (_, var middle, _) => middle,
    };

Console.WriteLine(Middle((1, 42, 9)));
Console.WriteLine(Middle(("a", "b", "c")));
