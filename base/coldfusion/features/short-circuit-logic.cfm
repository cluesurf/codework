<cfscript>
probeCount = 0;

boolean function safeDivides(required numeric divisor, required numeric dividend) {
    return divisor != 0 && (dividend % divisor == 0);
}

boolean function probeSideEffect() {
    probeCount++;
    return true;
}

divOk = safeDivides(0, 10);
orOk = true || probeSideEffect();
writeOutput(divOk & ", " & orOk & ", " & probeCount);
</cfscript>
