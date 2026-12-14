using System;

static string HttpLabel(int code) => code switch
{
    200 => "ok",
    404 => "not_found",
    500 => "server_error",
    _ => "other",
};

Console.WriteLine(HttpLabel(200));
Console.WriteLine(HttpLabel(404));
Console.WriteLine(HttpLabel(418));
