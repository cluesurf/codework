typedef float Coord;

float manhattan(Coord x, Coord y) {
    return (x < 0.0f ? -x : x) + (y < 0.0f ? -y : y);
}

void main() {
    float px = 3.0f;
    float py = 4.0f;
    Coord dist = manhattan(px, py);
    print(dist + "\n");
}
