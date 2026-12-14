% Square brackets construct dense numeric arrays directly in source
[count, firstPrime, lastPrime] = inspectPrimes();
assert(count == 5 && firstPrime == 2 && lastPrime == 11);

function [count, firstVal, lastVal] = inspectPrimes()
    primes = [2, 3, 5, 7, 11];
    count = numel(primes);
    firstVal = primes(1);
    lastVal = primes(end);
end
