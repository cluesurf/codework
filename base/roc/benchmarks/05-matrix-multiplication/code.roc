module [MatmulSummary, matmul_and_summarize]

MatmulSummary : {
    trace : F64,
    sum : F64,
    c00 : F64,
    cmid : F64,
    clast : F64,
}

matmul_and_summarize : U64, List(F64), List(F64) -> MatmulSummary
matmul_and_summarize = |n, a, b| {
    count = n * n
    var $c = List.repeat(0.0f64, count)

    var $i : U64 = 0
    while $i < n {
        i_row = $i * n
        var $k : U64 = 0
        while $k < n {
            aik = Result.with_default(List.get(a, i_row + $k), 0.0)
            k_row = $k * n
            var $j : U64 = 0
            while $j < n {
                cur = Result.with_default(List.get($c, i_row + $j), 0.0)
                bkj = Result.with_default(List.get(b, k_row + $j), 0.0)
                $c = List.set($c, i_row + $j, cur + aik * bkj)
                $j = $j + 1
            }
            $k = $k + 1
        }
        $i = $i + 1
    }

    var $trace = 0.0f64
    var $d : U64 = 0
    while $d < n {
        $trace = $trace + Result.with_default(List.get($c, $d * n + $d), 0.0)
        $d = $d + 1
    }

    var $sum = 0.0f64
    for v in $c {
        $sum = $sum + v
    }

    mid = n // 2
    c00 = Result.with_default(List.get($c, 0), 0.0)
    cmid = Result.with_default(List.get($c, mid * n + mid), 0.0)
    clast = Result.with_default(List.get($c, count - 1), 0.0)

    { trace: $trace, sum: $sum, c00, cmid, clast }
}
