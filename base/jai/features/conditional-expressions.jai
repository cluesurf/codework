#import "Basic";

classify :: (temperature: int) -> string {
    tier := ifx temperature >= 30 then "hot" else ifx temperature >= 15 then "mild" else "cold";
    return tier;
}

main :: () {
    print("% % %\n", classify(32), classify(20), classify(5));
}
