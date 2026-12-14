// Ternary conditional expression initializes an immutable binding directly
temp = 22;
tier = temp >= 30 ? "hot" : (temp >= 15 ? "mild" : "cold");

echo(tier); // ECHO: "mild"
