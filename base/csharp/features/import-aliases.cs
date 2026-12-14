namespace JsonParser
{
    public static class Document { public static string Parse(string input) => "json_ok"; }
}

namespace TomlParser
{
    public static class Document { public static string Parse(string input) => "toml_ok"; }
}

namespace Demo
{
    using System;
    using JsonDocument = JsonParser.Document;
    using TomlDocument = TomlParser.Document;

    static class Program
    {
        static void Main()
        {
            Console.WriteLine(JsonDocument.Parse("{}"));
            Console.WriteLine(TomlDocument.Parse("a = 1"));
        }
    }
}
