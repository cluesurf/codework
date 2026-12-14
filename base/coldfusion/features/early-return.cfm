<cfscript>
numeric function firstEven(required array nums) {
    for (n in nums) {
        if (n % 2 == 0) {
            return n;
        }
    }
    return -1;
}

writeOutput(firstEven([3, 7, 8, 10]));
</cfscript>
