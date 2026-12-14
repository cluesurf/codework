class TokenIssuer extends Object;

final function string Algorithm() {
    return "SHA-256";
}

function string Label() {
    return "default";
}

class CustomIssuer extends TokenIssuer;

function string Label() {
    return "custom";
}
