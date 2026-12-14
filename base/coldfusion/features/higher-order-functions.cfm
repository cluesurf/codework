<cfscript>
numeric function applyTwice(required function fn, required numeric value) {
    return fn(fn(value));
}

result = applyTwice(function(x) { return x + 3; }, 4);
writeOutput(result);
</cfscript>
