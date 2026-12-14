fn grade(score) {
    switch score {
        90..=100 => "A",
        80..=89 => "B",
        0..=79 => "C",
        _ => "invalid",
    }
}

print(grade(95)); // A
print(grade(84)); // B
print(grade(72)); // C
