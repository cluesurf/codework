<cfscript>
numeric function addOne(required numeric x) { return x + 1; }
numeric function square(required numeric x) { return x * x; }

ops = [addOne, square];
value = 3;
for (op in ops) {
    value = op(value);
}
writeOutput(value);
</cfscript>
