Object subclass: AccessControl [
    AccessControl class >> isAllowedRole: role [
        ^#('admin' 'editor' 'viewer') includes: role
    ]
]

Eval [
    Transcript show: (AccessControl isAllowedRole: 'editor') printString; cr.
    Transcript show: (AccessControl isAllowedRole: 'guest') printString; cr.
]
