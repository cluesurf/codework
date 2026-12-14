def circleArea(radius: Float64): Float64 =
    3.141592653589793 * radius * radius

def main(): Unit \ IO =
    let posInf = 1.0 / 0.0;
    let notNum = 0.0 / 0.0;
    println(circleArea(2.5));
    println(posInf);
    println((Float64.isNan(notNum), notNum != notNum))
