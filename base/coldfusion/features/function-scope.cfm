<cfscript>
string function pickLabel(required boolean flag) {
    if (flag) {
        var label = "enabled";
    } else {
        var label = "disabled";
    }
    return label;
}

writeOutput(pickLabel(true));
</cfscript>
