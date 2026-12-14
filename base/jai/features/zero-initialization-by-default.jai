#import "Basic";

Metrics :: struct {
    count:  int;
    ratio:  float64;
    active: bool;
    label:  string;
}

main :: () {
    metrics: Metrics;
    print("count=% ratio=% active=% label=\"%\"\n", metrics.count, metrics.ratio, metrics.active, metrics.label);
}
