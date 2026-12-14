Object subclass: ApiController [
    healthCheck [
        <route: '/health'>
        ^'ok'
    ]
]

Eval [
    | method routePragma path |
    method := ApiController >> #healthCheck.
    routePragma := method attributes detect: [ :pragma | pragma selector = #route: ].
    path := routePragma arguments first.
    Transcript show: path; cr.
]
