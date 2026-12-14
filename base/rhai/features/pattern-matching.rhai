fn classifyScore(score) {
    switch score {
        100 => "perfect",
        80..=99 => "strong",
        60..=79 => "passing",
        _ => "retry",
    }
}

print(classifyScore(100)); // perfect
print(classifyScore(88));  // strong
print(classifyScore(65));  // passing
print(classifyScore(42));  // retry
