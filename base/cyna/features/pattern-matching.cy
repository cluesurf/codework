fn classify_score(score: i32): string {
    switch score {
        case 100: return "perfect";
        case 80..=99: return "strong";
        case 60..=79: return "passing";
        default: return "retry";
    }
}

const s1: string = classify_score(100);
const s2: string = classify_score(88);
const s3: string = classify_score(65);
const s4: string = classify_score(42);
