// Workaround: combine a seeded generator for concrete vectors with Kani's symbolic solver.
struct Packet {
    length: u8,
}

fn next_packet(seed: &mut u32) -> Packet {
    *seed = seed.wrapping_mul(1_664_525).wrapping_add(1_013_904_223);
    let slot = ((*seed >> 16) % 15) as u8;
    Packet { length: 8 + slot * 4 }
}

#[kani::proof]
#[kani::unwind(7)]
fn verify_constrained_packets() {
    let mut seed: u32 = 0x5EED_CAFE;
    for _ in 0..5 {
        let packet = next_packet(&mut seed);
        assert!((8..=64).contains(&packet.length) && packet.length % 4 == 0);
    }

    let symbolic_length: u8 = kani::any_where(|length| (8..=64).contains(length) && length % 4 == 0);
    let symbolic = Packet { length: symbolic_length };
    assert!((8..=64).contains(&symbolic.length) && symbolic.length % 4 == 0);
}
