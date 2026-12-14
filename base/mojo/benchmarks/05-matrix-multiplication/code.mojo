from std.memory import UnsafePointer


@fieldwise_init
struct MatmulSummary(Copyable, Movable):
    var trace: Float64
    var total_sum: Float64
    var c00: Float64
    var cmid: Float64
    var clast: Float64


fn matmul_and_summarize(
    n: Int,
    a: UnsafePointer[Float64],
    b: UnsafePointer[Float64],
) -> MatmulSummary:
    var count = n * n
    var c = UnsafePointer[Float64].alloc(count)
    for i in range(count):
        c[i] = 0.0

    for i in range(n):
        var i_row = i * n
        for k in range(n):
            var aik = a[i_row + k]
            var k_row = k * n
            for j in range(n):
                c[i_row + j] += aik * b[k_row + j]

    var trace: Float64 = 0.0
    for i in range(n):
        trace += c[i * n + i]

    var total_sum: Float64 = 0.0
    for i in range(count):
        total_sum += c[i]

    var mid = n // 2
    var c00 = c[0]
    var cmid = c[mid * n + mid]
    var clast = c[count - 1]

    c.free()
    return MatmulSummary(trace, total_sum, c00, cmid, clast)
