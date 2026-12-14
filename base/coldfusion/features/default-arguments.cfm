<cfscript>
string function greet(required string name, string punctuation = "!") {
    return "Hello, #name##punctuation#";
}

writeOutput(greet("Ada") & " | " & greet("Ada", "?"));
</cfscript>
