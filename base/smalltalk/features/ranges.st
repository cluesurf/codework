Object subclass: RangeMath [
    RangeMath class >> sumFrom: start to: finish step: step [
        ^(start to: finish by: step)
            inject: 0
            into: [ :accumulator :value | accumulator + value ]
    ]
]

Eval [
    Transcript show: (RangeMath sumFrom: 2 to: 10 step: 2) printString; cr.
]
