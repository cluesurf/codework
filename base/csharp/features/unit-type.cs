using System;

static ValueTuple RecordPing() => ValueTuple.Create();

static bool VerifyUnit()
{
    ValueTuple done = RecordPing();
    return done.Equals(default(ValueTuple));
}

Console.WriteLine(VerifyUnit());
