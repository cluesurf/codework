module LiteralPatterns

str httpLabel(int code) {
    switch (code) {
        case 200: return "ok";
        case 404: return "not found";
        case 500: return "server error";
        default: return "other";
    }
}
