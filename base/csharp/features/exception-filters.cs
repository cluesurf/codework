using System;

static string HandleHttpStatus(int code)
{
    try
    {
        throw new HttpError(code);
    }
    catch (HttpError error) when (error.Code == 404)
    {
        return "not found";
    }
}

Console.WriteLine(HandleHttpStatus(404));

sealed class HttpError(int code) : Exception($"HTTP {code}")
{
    public int Code { get; } = code;
}
