<cfscript>
numeric function clamp(required numeric value, required numeric low, required numeric high) {
    if (value < low) {
        return low;
    } else if (value > high) {
        return high;
    } else {
        return value;
    }
}

writeOutput(clamp(-2, 0, 10) & "," & clamp(5, 0, 10) & "," & clamp(20, 0, 10));
</cfscript>
