using System;

const int MAX_RETRIES = 3;

static int TotalAttempts(int extra) => MAX_RETRIES + extra;

Console.WriteLine(TotalAttempts(2));
