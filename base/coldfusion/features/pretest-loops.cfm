<cfscript>
numeric function halvings(required numeric n) {
    var current = n;
    var steps = 0;
    while (current > 1) {
        current = int(current / 2);
        steps++;
    }
    return steps;
}

writeOutput(halvings(1) & ", " & halvings(16));
</cfscript>
