LET $greeting = "Hello, \"world\"\n";

RETURN {
  text: $greeting,
  length: string::len($greeting),
  ends_with_lf: string::ends_with($greeting, "\n"),
};
