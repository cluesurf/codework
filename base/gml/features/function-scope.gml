function pickLabel(flag) {
    if (flag) {
        var label = "enabled";
    } else {
        var label = "disabled";
    }
    return label;
}

var picked = pickLabel(true);
