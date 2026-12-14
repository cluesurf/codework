<cfscript>
function loadRaw(flag) {
    return flag ? 21 : "bad";
}

numeric function doubleCount(required numeric n) {
    return n * 2;
}

writeOutput(doubleCount(loadRaw(true)));
// doubleCount(loadRaw(false)) throws a runtime type-check exception on "bad"
</cfscript>
