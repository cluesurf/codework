from std.benchmark import run, keep


fn benchmark_sum_100():
    var total = 0
    for step in range(1, 101):
        total += step
    keep(total)


fn main():
    var report = run[benchmark_sum_100]()
    report.print()
