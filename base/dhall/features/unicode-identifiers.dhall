-- Dhall natively accepts Unicode lambda, arrow, and equivalence symbols;
-- identifier labels remain ASCII while π (3.14159) is scaled by 100000.
let circleAreaScaled
    : Natural → Natural
    = λ(radius : Natural) →
        let piScaled = 314159
        let delta = radius * radius
        in  piScaled * delta

let _ = assert : circleAreaScaled 2 ≡ 1256636

let _ = assert : circleAreaScaled 1 ≡ 314159

in  circleAreaScaled
