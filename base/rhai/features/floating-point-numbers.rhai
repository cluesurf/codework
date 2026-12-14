fn circleArea(radius) {
    3.141592653589793 * radius * radius
}

let area = circleArea(2.5);
let pos_inf = 1.0 / 0.0;
let not_num = 0.0 / 0.0;

print(area);                 // 19.634954084936208
print(pos_inf.is_infinite()); // true
print(not_num != not_num);   // true
