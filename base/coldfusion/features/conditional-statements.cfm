<cfscript>
void function recordSign(required numeric n, required array log) {
    if (n > 0) {
        arrayAppend(log, "pos");
    } else if (n == 0) {
        arrayAppend(log, "zero");
    } else {
        arrayAppend(log, "neg");
    }
}

log = [];
recordSign(4, log);
recordSign(0, log);
recordSign(-2, log);
writeOutput(arrayToList(log));
</cfscript>
