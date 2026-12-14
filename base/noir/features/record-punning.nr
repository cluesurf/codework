struct Endpoint {
    host: str<9>,
    port: u16,
}

#[test]
fn test_record_punning() {
    let host: str<9> = "api.local";
    let port: u16 = 443;
    let endpoint = Endpoint { host, port };

    {
        let Endpoint { host, port } = endpoint;
        assert_eq(host, "api.local");
        assert_eq(port, 443);
    }
}
