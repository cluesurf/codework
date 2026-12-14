using System;
using System.Reflection;

var method = typeof(Api).GetMethod(nameof(Api.HealthCheck))!;
var route = method.GetCustomAttribute<RouteAttribute>()!;
Console.WriteLine(route.Path);

[AttributeUsage(AttributeTargets.Method)]
sealed class RouteAttribute(string path) : Attribute
{
    public string Path { get; } = path;
}

static class Api
{
    [Route("/health")]
    public static string HealthCheck() => "ok";
}
