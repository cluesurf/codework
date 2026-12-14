<cfscript>
string function displayName(any nickname) {
    if (isNull(nickname)) {
        return "guest";
    }
    return nickname;
}

nickname = null;
writeOutput(displayName(nickname) & ", " & displayName("Ada"));
</cfscript>
