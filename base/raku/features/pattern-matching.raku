sub classifyScore(Int $score --> Str) {
    given $score {
        when 100    { 'perfect' }
        when 80..99 { 'strong' }
        when 60..79 { 'passing' }
        default     { 'retry' }
    }
}

say classifyScore(100);
say classifyScore(88);
say classifyScore(65);
say classifyScore(42);
