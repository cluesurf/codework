sub normalizeName(Str $raw --> Str) {
    $raw
        ==> map({ .trim })
        ==> map({ |.words })
        ==> map({ .tc })
        ==> join(' ')
}

say normalizeName(' ada lovelace ');
