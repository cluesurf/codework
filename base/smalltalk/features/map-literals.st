"Smalltalk constructs inline key-value dictionaries via Association pairs inside dynamic arrays."
Object subclass: ServicePorts [
    ServicePorts class >> lookupPort: serviceName [
        | ports |
        ports := Dictionary from: {
            'http' -> 80.
            'https' -> 443.
            'ssh' -> 22
        }.
        ^ports at: serviceName
    ]
]

Eval [
    Transcript show: (ServicePorts lookupPort: 'https') printString; cr.
    Transcript show: (ServicePorts lookupPort: 'ssh') printString; cr.
]
