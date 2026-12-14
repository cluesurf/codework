contract ShortCircuit {
    probeCount: Int as uint32 = 0;

    fun safeDivides(divisor: Int, dividend: Int): Bool {
        return divisor != 0 && (dividend % divisor == 0);
    }

    fun probeSideEffect(): Bool {
        self.probeCount += 1;
        return true;
    }

    get fun verify(): Int {
        let a: Bool = self.safeDivides(0, 10);
        let b: Bool = true || self.probeSideEffect();
        return (!a && b) ? self.probeCount : -1;
    }
}
