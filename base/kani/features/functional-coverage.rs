struct OpcodeCoverage {
    low_hit: bool,
    high_hit: bool,
}

impl OpcodeCoverage {
    fn new() -> Self {
        Self { low_hit: false, high_hit: false }
    }

    fn sample(&mut self, opcode: u8) {
        if opcode <= 3 {
            self.low_hit = true;
            kani::cover!(true, "low bin 0..=3 hit");
        } else if opcode <= 7 {
            self.high_hit = true;
            kani::cover!(true, "high bin 4..=7 hit");
        }
    }

    fn coverage_percent(&self) -> u32 {
        (u32::from(self.low_hit) + u32::from(self.high_hit)) * 50
    }
}

#[kani::proof]
fn verify_functional_coverage() {
    let mut coverage = OpcodeCoverage::new();
    coverage.sample(1);
    coverage.sample(2);
    assert_eq!(coverage.coverage_percent(), 50);

    coverage.sample(6);
    assert_eq!(coverage.coverage_percent(), 100);
}
