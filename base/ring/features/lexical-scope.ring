base = 10

func addBase(x)
    return x + base

func runCaller(base)
    // Parameter 'base' is local (100); addBase still resolves outer base (10)
    return addBase(5)

see runCaller(100) + nl
