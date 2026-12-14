# RDF (RealDoubleField) uses IEEE-754 binary64 arithmetic with +infinity and NaN.
def circle_area(radius):
    return RDF(3.141592653589793) * radius * radius


area = circle_area(RDF(2.5))
infinity = RDF(1.0) / RDF(0.0)
not_a_number = RDF(0.0) / RDF(0.0)

assert abs(area - 19.634954084936208) < 1e-12
assert infinity.is_infinity()
assert not_a_number.is_NaN() and not_a_number != not_a_number
print(area, infinity, not_a_number.is_NaN())
