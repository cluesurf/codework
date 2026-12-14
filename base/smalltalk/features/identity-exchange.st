Object subclass: Tag [
    | name |

    Tag class >> name: aName [
        ^self new initName: aName
    ]

    initName: aName [
        name := aName.
    ]

    name [ ^name ]
]

Eval [
    | alpha holder beta |
    alpha := Tag name: 'A'.
    holder := alpha.
    beta := Tag name: 'B'.
    alpha become: beta.
    Transcript show: holder name; cr.
    Transcript show: beta name; cr.
]
