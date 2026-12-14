grammar LexicalScope;

@members {
    final int base = 10;
    int addBase(int x) { return x + base; }
}

caller returns [int result]
    locals [int base = 100]
    : EOF { $result = addBase(5); }
    ;
