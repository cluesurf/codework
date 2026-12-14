<cfscript>
primes = [2, 3, 5, 7, 11];
count = arrayLen(primes);
first = primes[1];
last = primes[count];
writeOutput(count & ", " & first & ", " & last);
</cfscript>
