<cfscript>
// Double the supplied numeric value.
numeric function doubleValue(required numeric n) {
    return n * 2; // multiplies n by 2
}

writeOutput(doubleValue(21));
</cfscript>
