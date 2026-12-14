<cfscript>
function makeAdder(required numeric step) {
    return function(required numeric value) {
        return value + step;
    };
}

addFive = makeAdder(5);
writeOutput(addFive(7));
</cfscript>
