<cfscript>
words = ["ant", "bear", "cat"];
total = 0;
for (word in words) {
    total += len(word);
}
writeOutput(total);
</cfscript>
