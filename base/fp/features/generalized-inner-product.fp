# Standard (+.*) and tropical (min.+) matrix products via insert and apply-to-all
Def stdInner = (/+) o (@*) o trans
Def tropInner = (/min) o (@+) o trans
Def matMul = (@(@stdInner)) o (@distl) o distr o [1, trans o 2]
Def tropMul = (@(@tropInner)) o (@distl) o distr o [1, trans o 2]

matMul : <<<0, 3>, <2, 0>>, <<1, 4>, <5, 2>>>
tropMul : <<<0, 3>, <2, 0>>, <<1, 4>, <5, 2>>>
