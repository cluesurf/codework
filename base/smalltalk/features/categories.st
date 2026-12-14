String extend [
    shouted [
        <category: 'formatting'>
        ^self asUppercase, '!'
    ]
]

Eval [
    Transcript show: 'hello' shouted; cr.
    Transcript show: 'ready' shouted; cr.
]
