#Requires AutoHotkey v2.0

TailPair(items) {
    return [items[-1], items[-2]]
}

pair := TailPair([10, 20, 30, 40, 50]) ; [50, 40]
