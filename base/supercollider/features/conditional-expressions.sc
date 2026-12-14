(
var temp = 22;
var tier = if (temp >= 30) {
    "hot"
} {
    if (temp >= 15) { "mild" } { "cold" }
};
tier.postln;
)
