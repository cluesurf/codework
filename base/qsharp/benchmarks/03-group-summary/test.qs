namespace Test {
    import Std.Diagnostics.Fact;
    import Std.Math.AbsD;
    import Code.SummarizeGroup;

    @EntryPoint()
    operation Main() : Unit {
        let categories = ["alpha", "beta", "alpha", "beta", "alpha", "alpha"];
        let values = [2.0, 10.0, 4.0, 20.0, 6.0, 8.0];

        let (alphaCount, alphaMean, alphaMedian, alphaStd) = SummarizeGroup(categories, values, "alpha");
        Fact(alphaCount == 4, "alpha count mismatch");
        Fact(AbsD(alphaMean - 5.0) < 1e-6, "alpha mean mismatch");
        Fact(AbsD(alphaMedian - 5.0) < 1e-6, "alpha median mismatch");
        Fact(AbsD(alphaStd - 2.2360679775) < 1e-5, "alpha stddev mismatch");

        let (betaCount, betaMean, betaMedian, betaStd) = SummarizeGroup(categories, values, "beta");
        Fact(betaCount == 2, "beta count mismatch");
        Fact(AbsD(betaMean - 15.0) < 1e-6, "beta mean mismatch");
        Fact(AbsD(betaMedian - 15.0) < 1e-6, "beta median mismatch");
        Fact(AbsD(betaStd - 5.0) < 1e-6, "beta stddev mismatch");

        Message($"alpha {alphaCount} {alphaMean} {alphaMedian} {alphaStd}");
    }
}
