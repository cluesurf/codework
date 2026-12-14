*** Keywords ***
Call Libc Abs
    [Arguments]    ${value}
    ${libc}=    Evaluate    ctypes.CDLL(ctypes.util.find_library('c'))    modules=ctypes,ctypes.util
    ${res}=    Evaluate    $libc.abs(ctypes.c_int32(${value}))    modules=ctypes
    RETURN    ${res}

*** Test Cases ***
Invoke Foreign C Function
    ${pos}=    Call Libc Abs    ${-42}
    ${same}=    Call Libc Abs    ${17}
    Should Be Equal As Integers    ${pos}    42
    Should Be Equal As Integers    ${same}    17
