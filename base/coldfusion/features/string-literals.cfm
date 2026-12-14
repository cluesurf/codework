<cfscript>
greeting = "Hello, ""world""" & chr(10);
endsWithLf = right(greeting, 1) == chr(10);
writeOutput(greeting & endsWithLf);
</cfscript>
