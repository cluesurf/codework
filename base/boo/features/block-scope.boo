class BlockScopeDemo:
    public static final total as int = 10

    static def run() as (int):
        innerTotal = 0
        if true:
            total as int = 25
            innerTotal = total
        return (innerTotal, BlockScopeDemo.total)

innerTotal, outerTotal = BlockScopeDemo.run()
print("($(innerTotal), $(outerTotal))")  # (25, 10)
