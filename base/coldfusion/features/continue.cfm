<cfscript>
items = [3, -1, 4, -2, 5];
total = 0;
for (item in items) {
    if (item < 0) {
        continue;
    }
    total += item;
}
writeOutput(total);
</cfscript>
