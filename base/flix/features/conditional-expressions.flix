def classify(temp: Int32): String =
    let tier = if (temp >= 30) "hot" else if (temp >= 15) "mild" else "cold";
    tier

def main(): Unit \ IO =
    println(classify(32));
    println(classify(20));
    println(classify(5))
