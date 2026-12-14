import haxe.rtti.Meta;

class Api {
    public function new() {}

    @Route("/health")
    public function healthCheck():String {
        return "ok";
    }
}

class Main {
    static function main() {
        final fieldsMeta = Meta.getFields(Api);
        final routeArgs:Array<Dynamic> = fieldsMeta.healthCheck.Route;
        trace(routeArgs[0]);
    }
}
