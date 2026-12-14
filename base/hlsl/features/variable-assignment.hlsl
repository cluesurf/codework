int computeFinalScore() {
    int score = 10;
    score = score + 15;
    score = 40;
    return score;
}

RWStructuredBuffer<int> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    results[0] = computeFinalScore();
}
