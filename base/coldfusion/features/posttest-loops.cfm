<cfscript>
numeric function countDigits(required numeric n) {
    var value = abs(n);
    var digits = 0;
    do {
        value = int(value / 10);
        digits++;
    } while (value > 0);
    return digits;
}

writeOutput(countDigits(0) & ", " & countDigits(2048));
</cfscript>
