scalar a = 19
scalar b = 23

python:
from sfi import Scalar
Scalar.setValue("sum_ab", Scalar.getValue("a") + Scalar.getValue("b"))
end

display sum_ab
