import thread;

fn computePipeline() -> i32 {
    let channel = thread.queue<i32>(1);
    let output = thread.queue<i32>(1);
    let workerA = thread_spawn(channel) {
        channel.qput(21);
    };
    let workerB = thread_spawn(channel, output) {
        let value = channel.qget<i32>();
        output.qput(value * 2);
    };
    workerA.join();
    workerB.join();
    return output.qget<i32>();
}

fn main() {
    print(computePipeline()); // 42
}
