<cfscript>
callCounter = 0;
numeric function bumpSlot(required array counts, required function getIndex) {
    counts[getIndex()] += 5;
    return counts[1];
}

counts = [10, 20];
updated = bumpSlot(counts, function() {
    callCounter++;
    return 1;
});
writeOutput(updated & " (calls=" & callCounter & ")");
</cfscript>
