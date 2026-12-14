@:structInit
class ServerOptions {
    public final host:String;
    public final port:Int;
    public final tls:Bool;

    public function new(host:String = "localhost", port:Int = 8080, tls:Bool = false) {
        this.host = host;
        this.port = port;
        this.tls = tls;
    }
}

class Main {
    static function main() {
        final options:ServerOptions = {port: 9000};
        trace('host=${options.host} port=${options.port} tls=${options.tls}');
    }
}
