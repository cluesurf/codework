import thread;

fn scopedSum() -> i32 {
    let outA = thread.queue<i32>(1);
    let outB = thread.queue<i32>(1);
    let taskA = thread_spawn(outA) { outA.qput(2 * 21); };
    let taskB = thread_spawn(outB) { outB.qput(1 + 1); };
    defer {
        taskA.join();
        taskB.join();
    }
    return outA.qget<i32>() + outB.qget<i32>();
}

fn main() {
    print(scopedSum()); // 44
}
