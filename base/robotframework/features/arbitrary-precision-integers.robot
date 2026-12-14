*** Test Cases ***
Exact Big Integers Without Overflow
    ${pow2}=    Evaluate    2 ** 100
    ${fact30}=    Evaluate    math.factorial(30)    modules=math
    Should Be Equal As Strings    ${pow2}    1267650600228229401496703205376
    Should Be Equal As Strings    ${fact30}    265252859812191058636308480000000
