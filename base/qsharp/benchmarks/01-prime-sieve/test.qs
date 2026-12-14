namespace Test {
    import Std.Diagnostics.Fact;
    import Code.SievePrimes;

    @EntryPoint()
    operation Main() : Unit {
        let (countSmall, lastSmall, sumSmall) = SievePrimes(10);
        Fact(countSmall == 4 and lastSmall == 7 and sumSmall == 17, "Sieve(10) mismatch");

        let (countMedium, lastMedium, sumMedium) = SievePrimes(1000);
        Fact(countMedium == 168 and lastMedium == 997 and sumMedium == 76127, "Sieve(1000) mismatch");

        Message($"{countMedium} {lastMedium} {sumMedium}");
    }
}
