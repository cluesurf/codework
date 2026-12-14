<cfscript>
numeric function parsePositive(required string text) {
    var value = val(text);
    if (!isNumeric(text) || value <= 0) {
        throw(type="InvalidInput", message="Expected positive integer");
    }
    return value;
}

numeric function safeParse(required string text) {
    try {
        return parsePositive(text);
    } catch (InvalidInput e) {
        return 0;
    }
}

writeOutput(safeParse("-4") & ", " & safeParse("12"));
</cfscript>
