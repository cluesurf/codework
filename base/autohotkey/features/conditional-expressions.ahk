#Requires AutoHotkey v2.0

ClassifyTemp(temp) {
    tier := temp >= 30 ? "hot" : temp >= 15 ? "mild" : "cold"
    return tier
}

label := ClassifyTemp(22) ; "mild"
