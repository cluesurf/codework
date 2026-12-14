using System;

static int LoadConfigurationPort(string text)
{
    try
    {
        return int.Parse(text);
    }
    catch (FormatException cause)
    {
        throw new ConfigurationException($"Invalid port: {text}", cause);
    }
}

Console.WriteLine(LoadConfigurationPort("8080"));
try
{
    LoadConfigurationPort("abc");
}
catch (ConfigurationException error)
{
    Console.WriteLine($"{error.GetType().Name} caused by {error.InnerException?.GetType().Name}");
}

sealed class ConfigurationException(string message, Exception innerException)
    : Exception(message, innerException);
