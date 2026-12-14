set greeting to "Hello, \"world\"\n"
set endsWithNewline to (character -1 of greeting is linefeed)
return {greeting, endsWithNewline}
