rule GreetingStringLiteral
{
    strings:
        $greeting = "Hello, \"world\"\n"
    condition:
        $greeting and !greeting[1] == 15
}
