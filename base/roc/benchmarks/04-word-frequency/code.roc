module [count_words]

compare_ascii : List(U8), List(U8) -> [LT, EQ, GT]
compare_ascii = |a, b| {
    len_a = List.len(a)
    len_b = List.len(b)
    min_len = if len_a < len_b { len_a } else { len_b }
    var $i = 0
    while $i < min_len {
        ba = Result.with_default(List.get(a, $i), 0)
        bb = Result.with_default(List.get(b, $i), 0)
        if ba < bb {
            return LT
        }
        if ba > bb {
            return GT
        }
        $i = $i + 1
    }
    if len_a < len_b {
        LT
    } else if len_a > len_b {
        GT
    } else {
        EQ
    }
}

count_words : List(U8) -> (List((Str, U64)), U64, U64)
count_words = |bytes| {
    var $counts : Dict(Str, U64) = Dict.empty({})
    var $total_words : U64 = 0
    var $word_bytes : List(U8) = []

    for byte in bytes {
        if byte >= 65 && byte <= 90 {
            $word_bytes = List.append($word_bytes, byte + 32)
        } else if byte >= 97 && byte <= 122 {
            $word_bytes = List.append($word_bytes, byte)
        } else if !List.is_empty($word_bytes) {
            word = Result.with_default(Str.from_utf8($word_bytes), "")
            prev = Result.with_default(Dict.get($counts, word), 0)
            $counts = Dict.insert($counts, word, prev + 1)
            $total_words = $total_words + 1
            $word_bytes = []
        }
    }

    if !List.is_empty($word_bytes) {
        word = Result.with_default(Str.from_utf8($word_bytes), "")
        prev = Result.with_default(Dict.get($counts, word), 0)
        $counts = Dict.insert($counts, word, prev + 1)
        $total_words = $total_words + 1
    }

    sorted = Dict.to_list($counts)
        |> List.sort_with(|(w1, c1), (w2, c2)| {
            if c1 > c2 {
                LT
            } else if c1 < c2 {
                GT
            } else {
                compare_ascii(Str.to_utf8(w1), Str.to_utf8(w2))
            }
        })

    (sorted, $total_words, Dict.len($counts))
}
