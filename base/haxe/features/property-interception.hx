abstract PropertyInterceptor({target:Map<String, String>, accessedKeys:Array<String>}) {
    public function new(target:Map<String, String>) {
        this = {target: target, accessedKeys: []};
    }

    public function accessedKeys():Array<String> {
        return this.accessedKeys;
    }

    @:op(a.b)
    public function resolve(key:String):String {
        this.accessedKeys.push(key);
        final value = this.target.get(key);
        return value != null ? value : 'missing:$key';
    }
}

class Main {
    static function main() {
        final proxy = new PropertyInterceptor(["host" => "db"]);
        trace(proxy.host);
        trace(proxy.port);
        trace(proxy.accessedKeys());
    }
}
