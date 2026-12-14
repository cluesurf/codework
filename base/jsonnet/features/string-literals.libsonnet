local greeting = 'Hello, "world"\n';

{
  greeting: greeting,
  length: std.length(greeting),     // 15
  endsWithNewline: std.endsWith(greeting, '\n'),
}
