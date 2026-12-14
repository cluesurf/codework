Integer computeScore() {
    variable Integer score = 10;
    score = score + 15;
    score = 40;
    return score;
}

shared void run() {
    print(computeScore());
}
