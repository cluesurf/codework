#import "Basic";

compute_score :: () -> int {
    score := 10;
    score = score + 15;
    score = 40;
    return score;
}

main :: () {
    print("%\n", compute_score());
}
