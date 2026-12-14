namespace Test {
    import Std.Diagnostics.Fact;
    import Std.Math.AbsD;
    import Code.MultiplyMatrices;

    @EntryPoint()
    operation Main() : Unit {
        let left = [1.0, 2.0, 3.0, 4.0];
        let right = [5.0, 6.0, 7.0, 8.0];
        let (trace, total, firstCorner, middleCorner, lastCorner) = MultiplyMatrices(2, left, right);

        Fact(AbsD(trace - 69.0) < 1e-6, "trace mismatch");
        Fact(AbsD(total - 134.0) < 1e-6, "sum mismatch");
        Fact(AbsD(firstCorner - 19.0) < 1e-6, "top-left mismatch");
        Fact(AbsD(middleCorner - 50.0) < 1e-6, "middle mismatch");
        Fact(AbsD(lastCorner - 50.0) < 1e-6, "bottom-right mismatch");

        Message($"size 2 trace {trace} sum {total}");
    }
}
