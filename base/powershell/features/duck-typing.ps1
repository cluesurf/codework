class Dog {
    [string] Speak() {
        return 'woof'
    }
}

class Robot {
    [string] Speak() {
        return 'beep'
    }
}

function Invoke-Announce {
    param($Speaker)
    return $Speaker.Speak()
}

Invoke-Announce ([Dog]::new())
Invoke-Announce ([Robot]::new())
