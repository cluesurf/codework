class LexicalDemo:
    private static final base as int = 10

    static def addBase(value as int) as int:
        return value + base

    static def callWithShadow() as int:
        base as int = 100
        assert base == 100
        return addBase(5)

print(LexicalDemo.callWithShadow())  # 15
