def scale := 3
def scaleExpr := e__quasiParser.valueMaker(E.toQuote(scale)).substitute([])
def form := e`$scaleExpr * x`

println(form)
def result := form.eval(safeScope.with("x", 5))
println(result)
