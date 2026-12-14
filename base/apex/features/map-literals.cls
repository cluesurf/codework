public class MapLiteralDemo {
    public static Integer httpsPort() {
        Map<String, Integer> ports = new Map<String, Integer>{
            'http' => 80,
            'https' => 443,
            'ssh' => 22
        };
        return ports.get('https');
    }
}
