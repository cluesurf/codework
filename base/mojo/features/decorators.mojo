from std.collections import List


@always_inline
fn triple(value: Int) -> Int:
    return value * 3


fn trace_calls[
    func: fn(Int) thin -> Int,
](value: Int, mut history: List[Int]) -> Int:
    history.append(value)
    return func(value)


fn main():
    var history = List[Int]()
    print(trace_calls[triple](4, history))
    print(trace_calls[triple](7, history))
    print(history[0], history[1])
