class Main {
    static function httpLabel(code:Int):String {
        return switch (code) {
            case 200: "ok";
            case 404: "not_found";
            case 500: "server_error";
            case _: "other";
        };
    }

    static function main() {
        trace(httpLabel(200));
        trace(httpLabel(404));
        trace(httpLabel(418));
    }
}
