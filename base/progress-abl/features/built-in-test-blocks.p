/* ABLUnit (OpenEdge's standard test framework) discovers @Test methods alongside code */
USING OpenEdge.Core.Assert.

CLASS MathSuite:
    METHOD PUBLIC INTEGER AddValues (INPUT leftVal AS INTEGER, INPUT rightVal AS INTEGER):
        RETURN leftVal + rightVal.
    END METHOD.

    @Test.
    METHOD PUBLIC VOID TestAddsIntegers ():
        Assert:Equals(5, THIS-OBJECT:AddValues(2, 3)).
    END METHOD.
END CLASS.
