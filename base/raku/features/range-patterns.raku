sub grade(Int $score --> Str) {
    given $score {
        when 90..100 { 'A' }
        when 80..89  { 'B' }
        when 0..79   { 'C' }
        default      { 'invalid' }
    }
}

say grade(95);
say grade(80);
say grade(65);
