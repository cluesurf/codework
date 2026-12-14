Red []

#system [
    #import [
        "libc.so.6" cdecl [
            c-abs: "abs" [
                value [integer!]
                return: [integer!]
            ]
        ]
    ]
]

abs-ffi: routine [value [integer!] return: [integer!]] [
    c-abs value
]

print [abs-ffi -42 abs-ffi 17]  ; 42 17
