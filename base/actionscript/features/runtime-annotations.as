package demo {
    import flash.utils.describeType;

    public class Service {
        [Route(path="/health")]
        public function healthCheck():String { return "ok"; }

        public static function readRoute():String {
            var info:XML = describeType(Service);
            return info..method.(@name == "healthCheck")
                .metadata.(@name == "Route").arg.(@key == "path").@value;
        }
    }
}
