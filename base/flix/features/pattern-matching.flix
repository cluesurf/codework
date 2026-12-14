def classifyScore(score: Int32): String =
    match score {
        case 100                        => "perfect"
        case s if s >= 80 and s <= 99   => "strong"
        case s if s >= 60 and s <= 79   => "passing"
        case _                          => "retry"
    }

def main(): Unit \ IO =
    println(classifyScore(100));
    println(classifyScore(88));
    println(classifyScore(65));
    println(classifyScore(42))
