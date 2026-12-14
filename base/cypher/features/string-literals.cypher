WITH "Hello, \"world\"\n" AS greeting
RETURN greeting,
       greeting CONTAINS "\"world\"" AS hasQuote,
       greeting ENDS WITH "\n" AS endsWithNewline,
       size(greeting) AS charCount;
