def firstOrDefault(items: List[t], fallback: t): t =
    match items {
        case head :: _ => head
        case Nil       => fallback
    }

def main(): Unit \ IO =
    println(firstOrDefault(List#{10, 20}, 0));
    println(firstOrDefault((Nil: List[String]), "none"))
