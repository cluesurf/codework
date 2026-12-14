"Run under GNU Smalltalk's built-in profiler: gst -p integrated-profiler-and-tracer.st"
Object subclass: FibBenchmark [
    FibBenchmark class >> fib: number [
        number < 2 ifTrue: [ ^number ].
        ^(self fib: number - 1) + (self fib: number - 2)
    ]
]

Eval [
    | elapsed result |
    elapsed := Time millisecondsToRun: [
        result := FibBenchmark fib: 30.
    ].
    Transcript show: 'fib(30)=', result printString, ' ms=', elapsed printString; cr.
]
