"Hello, \"world\"\n" as $greeting
| {
    greeting: $greeting,
    length: ($greeting | length),
    endsWithNewline: ($greeting | endswith("\n"))
  }
