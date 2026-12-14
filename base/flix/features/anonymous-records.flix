def formatSummary(entry: { name = String, score = Int32 }): String =
    "${entry#name}: ${entry#score}"

def main(): Unit \ IO =
    println(formatSummary({ name = "Ada", score = 95 }))
