<cfscript>
void function runWithCleanup(required boolean shouldFail, required array log) {
    try {
        arrayAppend(log, "open");
        if (shouldFail) {
            throw(type="RunError", message="failure");
        }
    } finally {
        arrayAppend(log, "closed");
    }
}

log = [];
try { runWithCleanup(true, log); } catch (any e) {}
writeOutput(arrayToList(log));
</cfscript>
