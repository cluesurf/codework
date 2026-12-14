module demo::record_punning {
    public struct Endpoint has copy, drop {
        host: vector<u8>,
        port: u16,
    }

    #[test]
    fun test_record_punning() {
        let host = b"api.local";
        let port: u16 = 443;

        let endpoint = Endpoint { host, port };
        let Endpoint { host, port } = endpoint;

        assert!(host == b"api.local", 0);
        assert!(port == 443, 1);
    }
}
