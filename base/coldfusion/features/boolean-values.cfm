<cfscript>
isReady = true;
hasError = false;
canProceed = isReady && !hasError;
blocked = !isReady || hasError;
// ColdFusion treats non-zero numbers as truthy in boolean contexts
writeOutput(canProceed & ", " & blocked & ", " & yesNoFormat(1));
</cfscript>
