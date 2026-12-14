<cfscript>
numeric function effectiveTimeout(any timeout) {
    return timeout ?: 30;
}

missing = null;
writeOutput(effectiveTimeout(missing) & ", " & effectiveTimeout(0) & ", " & effectiveTimeout(15));
</cfscript>
