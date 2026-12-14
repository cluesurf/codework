import thread;

fn sumSlice(xs: const i32[3]) -> i32 {
    return xs[0] + xs[1] + xs[2];
}

fn main() {
    let shared = [2, 4, 6];
    let results = thread.queue<i32>(2);
    // Sharing a mutable var across workers fails static shared-nothing checks.
    let left = thread_spawn(shared, results) { results.qput(sumSlice(shared)); };
    let right = thread_spawn(shared, results) { results.qput(sumSlice(shared)); };
    left.join();
    right.join();
    print(results.qget<i32>(), " ", results.qget<i32>()); // 12 12
}
