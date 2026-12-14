Object subclass: PluginRegistry [
    Entries := nil.

    PluginRegistry class >> entries [
        Entries ifNil: [ Entries := OrderedCollection new ].
        ^Entries
    ]

    PluginRegistry class >> register: aClass [
        self entries add: aClass name asString.
    ]
]

Object subclass: RegisteredPlugin [
    RegisteredPlugin class >> registerSubclassNamed: className [
        | created |
        created := self
            subclass: className
            instanceVariableNames: ''
            classVariableNames: ''
            poolDictionaries: ''
            category: 'Plugins'.
        PluginRegistry register: created.
        ^created
    ]
]

Eval [
    RegisteredPlugin registerSubclassNamed: #PluginA.
    RegisteredPlugin registerSubclassNamed: #PluginB.
    Transcript show: PluginRegistry entries asArray printString; cr.
]
