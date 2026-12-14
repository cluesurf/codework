#Requires AutoHotkey v2.0

PickLabel(flag) {
    if flag {
        label := "enabled"
    } else {
        label := "disabled"
    }
    return label
}

result := PickLabel(true) ; "enabled"
