using System;

static string Process(bool firstOk, bool secondOk)
{
    string status = "ok";
    if (!firstOk)
    {
        status = "err1";
        goto cleanup;
    }
    if (!secondOk)
    {
        status = "err2";
        goto cleanup;
    }
cleanup:
    return $"{status}+cleaned";
}

Console.WriteLine(Process(true, true));
Console.WriteLine(Process(false, true));
