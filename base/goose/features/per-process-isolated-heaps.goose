import thread;

thread_fn workerA(outQueue: thread.Queue<i32[3]>) {
    var local = [1, 2, 3];
    outQueue.qput(local);
    local[0] = 99; // mutates only workerA's private data stack
}

thread_fn workerB(inQueue: thread.Queue<i32[3]>, done: thread.Queue<i32>) {
    let received = inQueue.qget<i32[3]>();
    done.qput(received[0] + received[1] + received[2]);
}

fn main() {
    let pipe = thread.queue<i32[3]>(1);
    let done = thread.queue<i32>(1);
    let a = thread_spawn(workerA, pipe);
    let b = thread_spawn(workerB, pipe, done);
    a.join();
    b.join();
    print(done.qget<i32>()); // 6
}
