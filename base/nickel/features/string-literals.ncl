let greeting = "Hello, \"world\"\n" in
{
  greeting = greeting,
  length = std.string.length greeting,
}
