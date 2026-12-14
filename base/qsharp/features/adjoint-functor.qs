namespace Example {
    import Std.Math.PI;
    import Std.Measurement.MResetZ;

    operation RotateZ(angle : Double, qubit : Qubit) : Unit is Adj {
        Rz(angle, qubit);
    }

    @EntryPoint()
    operation Main() : Result {
        use q = Qubit();
        RotateZ(PI() / 4.0, q);
        Adjoint RotateZ(PI() / 4.0, q);
        return MResetZ(q);
    }
}
