// Host Engine registers Vec2 and `engine.register_fn("+", |a: Vec2, b: Vec2| ...)`.
let left = vec2(1, 2);
let right = vec2(3, 4);
let sum = left + right;

print(`Vec2(${sum.x}, ${sum.y})`); // Vec2(4, 6)
