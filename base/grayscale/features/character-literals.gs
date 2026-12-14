fn main() -> i32 {
  let letter: char = 'A';
  let omega: char = 'Ω';
  let letterCode: u32 = letter as u32;
  let omegaCode: u32 = omega as u32;
  if letterCode == 65 && omegaCode == 937 {
    return 0;
  }
  return 1;
}
