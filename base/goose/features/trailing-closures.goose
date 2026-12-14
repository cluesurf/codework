fn repeatTimes<F>(count: i32, action: F) {
    for i in 0..count {
        action(i);
    }
}

fn main() {
    var steps: i32[>..] = [];
    repeatTimes(3) {
        steps.push(it);
    };
    print(steps[0], " ", steps[1], " ", steps[2]); // 0 1 2
}
