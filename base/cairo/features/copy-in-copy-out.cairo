#[derive(Copy, Drop)]
struct ScoreBox {
    score: u32,
    writes: u32,
}

#[generate_trait]
impl ScoreBoxImpl of ScoreBoxTrait {
    fn get(self: @ScoreBox) -> u32 { *self.score }
    fn set(ref self: ScoreBox, next: u32) { self.score = next; self.writes += 1; }
}

// Cairo `ref` parameters compile as copy-in / copy-out over immutable memory.
fn clamp_and_double(ref value: u32) {
    if value > 10 { value = 10; }
    value = value * 2;
}

fn apply_to_box(ref holder: ScoreBox) {
    let mut copy = holder.get();
    clamp_and_double(ref copy);
    holder.set(copy);
}

fn main() {
    let mut first = ScoreBox { score: 6, writes: 0 };
    apply_to_box(ref first);
    assert_eq!((first.score, first.writes), (12, 1));

    let mut second = ScoreBox { score: 15, writes: 0 };
    apply_to_box(ref second);
    assert_eq!((second.score, second.writes), (20, 1));
}
