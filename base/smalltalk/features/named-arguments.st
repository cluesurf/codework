Object subclass: Connection [
    Connection class >> host: host port: port tls: useTls [
        | scheme |
        scheme := useTls ifTrue: [ 'https' ] ifFalse: [ 'http' ].
        ^scheme, '://', host, ':', port printString
    ]

    Connection class >> tls: useTls port: port host: host [
        ^self host: host port: port tls: useTls
    ]
]

Eval [
    | url |
    url := Connection tls: true port: 443 host: 'example.com'.
    Transcript show: url; cr.
]
