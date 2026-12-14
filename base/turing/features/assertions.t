function positiveRatio (numerator, denominator : real) : real
    assert denominator > 0
    result numerator / denominator
end positiveRatio

put positiveRatio (15.0, 3.0)
