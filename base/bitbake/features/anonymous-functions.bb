# BitBake supports anonymous parse-time python () blocks and lambda closures
def makeAdder(step):
    return lambda value: value + step

python () {
    addFive = makeAdder(5)
    result_twelve = addFive(7)
    result_thirteen = makeAdder(10)(3)
    assert result_twelve == 12
    assert result_thirteen == 13
    d.setVar("ADDER_RESULT", str(result_twelve))
}
