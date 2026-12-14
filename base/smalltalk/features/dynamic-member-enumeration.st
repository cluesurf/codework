Object subclass: User [
    | id name active |

    User class >> id: anId name: aName active: isActive [
        ^self new initId: anId name: aName active: isActive
    ]

    initId: anId name: aName active: isActive [
        id := anId.
        name := aName.
        active := isActive.
    ]
]

Eval [
    | user keys |
    user := User id: 7 name: 'Ada' active: true.
    keys := user class allInstVarNames asSortedCollection asArray.
    Transcript show: keys printString; cr.
]
