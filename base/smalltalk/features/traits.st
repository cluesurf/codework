"Pharo and Squeak Smalltalk support first-class Traits composed with uses:."
"  Trait named: #TSummarizable uses: {} package: 'Demo'."
"  TSummarizable compile: 'summary ^''Article: '', self title'."
"  Object subclass: #Article uses: TSummarizable instanceVariableNames: 'title' classVariableNames: '' package: 'Demo'."

Object subclass: SummarizableTrait [
    SummarizableTrait class >> applyTo: targetClass [
        targetClass compile: 'summary ^''Article: '', self title'.
    ]
]

Object subclass: Article [
    | title |

    Article class >> title: aTitle [
        ^self new initTitle: aTitle
    ]

    initTitle: aTitle [
        title := aTitle.
    ]

    title [ ^title ]
]

Eval [
    SummarizableTrait applyTo: Article.
    Transcript show: (Article title: 'Notes') summary; cr.
]
