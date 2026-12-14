use std::collections::HashMap;

pub struct FrequencyReport {
    pub entries: Vec<(Vec<u8>, u64)>,
    pub total: u64,
    pub unique: usize,
}

pub fn count_words(data: &[u8]) -> FrequencyReport {
    let mut counts: HashMap<Vec<u8>, u64> = HashMap::new();
    let mut word: Vec<u8> = Vec::with_capacity(64);
    let mut total: u64 = 0;

    for &b in data {
        if b.is_ascii_alphabetic() {
            word.push(b.to_ascii_lowercase());
        } else if !word.is_empty() {
            if let Some(c) = counts.get_mut(&word) {
                *c += 1;
            } else {
                counts.insert(word.clone(), 1);
            }
            total += 1;
            word.clear();
        }
    }
    if !word.is_empty() {
        if let Some(c) = counts.get_mut(&word) {
            *c += 1;
        } else {
            counts.insert(word.clone(), 1);
        }
        total += 1;
    }

    let unique = counts.len();
    let mut entries: Vec<(Vec<u8>, u64)> = counts.into_iter().collect();
    entries.sort_unstable_by(|a, b| b.1.cmp(&a.1).then_with(|| a.0.cmp(&b.0)));

    FrequencyReport {
        entries,
        total,
        unique,
    }
}
