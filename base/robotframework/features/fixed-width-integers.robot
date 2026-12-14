*** Test Cases ***
Fixed Width Integer Storage Sizes
    ${smallSize}=    Evaluate    ctypes.sizeof(ctypes.c_int8(127))    modules=ctypes
    ${portSize}=    Evaluate    ctypes.sizeof(ctypes.c_uint16(65535))    modules=ctypes
    ${counterSize}=    Evaluate    ctypes.sizeof(ctypes.c_int64(1000000000000))    modules=ctypes
    Should Be Equal As Integers    ${smallSize}    1
    Should Be Equal As Integers    ${portSize}    2
    Should Be Equal As Integers    ${counterSize}    8
