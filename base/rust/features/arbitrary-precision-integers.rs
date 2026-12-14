// Standard crate: `num-bigint` (`BigUint`); self-contained base-10^9 growable integer below.
struct BigUint(Vec<u32>);

impl BigUint {
    fn multiply_by(&mut self, factor: u32) {
        let mut carry: u64 = 0;
        for limb in &mut self.0 {
            let product = (*limb as u64) * (factor as u64) + carry;
            *limb = (product % 1_000_000_000) as u32;
            carry = product / 1_000_000_000;
        }
        while carry > 0 { self.0.push((carry % 1_000_000_000) as u32); carry /= 1_000_000_000; }
    }
    fn to_decimal(&self) -> String {
        let mut limbs = self.0.iter().rev();
        let mut text = limbs.next().map_or_else(|| "0".into(), u32::to_string);
        for limb in limbs { text.push_str(&format!("{limb:09}")); }
        text
    }
}

fn main() {
    let (mut power, mut factorial) = (BigUint(vec![1]), BigUint(vec![1]));
    for _ in 0..100 { power.multiply_by(2); }
    for factor in 2..=30 { factorial.multiply_by(factor); }
    assert_eq!(power.to_decimal(), "1267650600228229401496703205376");
    assert_eq!(factorial.to_decimal(), "265252859812191058636308480000000");
}
