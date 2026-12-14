// Power Fx has no general assignment operator; mutable state is updated via
// Set() inside explicit behavioral formulas chained with semicolons
updateScore(): Number = {
    Set(score, 10);         // 10
    Set(score, score + 15); // 25
    Set(score, 40);         // 40
    score
};
