fn incrementDemo() -> vec3<i32> {
    var counter: i32 = 5;
    let before: i32 = counter;
    counter++;
    counter++;
    let after: i32 = counter;
    return vec3<i32>(before, after, counter);
}
