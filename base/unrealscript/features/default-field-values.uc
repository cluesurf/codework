class ServerConfig extends Object;

struct ServerOptions {
    var string Host;
    var int Port;
    var bool bTls;

    structdefaultproperties {
        Host="localhost"
        Port=8080
        bTls=false
    }
};

function ServerOptions CustomPort() {
    local ServerOptions Options;
    Options.Port = 9000;
    return Options;
}
