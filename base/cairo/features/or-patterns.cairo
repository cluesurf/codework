fn is_weekend(day: felt252) -> bool {
    match day {
        'Sat' | 'Sun' => true,
        _ => false,
    }
}

fn main() {
    assert_eq!(is_weekend('Sat'), true);
    assert_eq!(is_weekend('Sun'), true);
    assert_eq!(is_weekend('Mon'), false);
}
