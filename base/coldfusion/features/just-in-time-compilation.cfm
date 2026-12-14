<cfscript>
numeric function sumStep(required numeric n) {
    var total = 0;
    for (var i = 1; i <= n; i++) {
        total += i;
    }
    return total;
}

// Repeated invocations let the JVM HotSpot JIT tier sumStep up to native code.
result = sumStep(100000);
writeOutput(result);
</cfscript>
