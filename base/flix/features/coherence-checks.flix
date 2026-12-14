enum Score(Int32)

trait Summarizable[a] {
    pub def summarize(value: a): String
}

instance Summarizable[Score] {
    pub def summarize(value: Score): String = match value {
        case Score.Score(n) => "score: ${n}"
    }
}

// Defining a second `instance Summarizable[Score]` is rejected at compile time
// with a duplicate or overlapping instance coherence error.

def main(): Unit \ IO =
    println(Summarizable.summarize(Score.Score(10)))
