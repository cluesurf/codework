import "./stats";

// Imports exported declarations from `./stats.tact` cleanly without global namespace pollution
fun pickSmaller(): Int {
    return min(3, 7);
}
