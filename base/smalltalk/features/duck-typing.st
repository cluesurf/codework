Object subclass: Dog [
    speak [ ^'woof' ]
]

Object subclass: Robot [
    speak [ ^'beep' ]
]

Object subclass: Announcer [
    Announcer class >> announce: speaker [
        ^speaker speak
    ]
]

Eval [
    Transcript show: (Announcer announce: Dog new); cr.
    Transcript show: (Announcer announce: Robot new); cr.
]
