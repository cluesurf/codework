import ballerina/io;

client class StatusClient {
    private final string baseUrl;

    function init(string baseUrl) {
        self.baseUrl = baseUrl;
    }

    remote function get(string path) returns string|error {
        if path == "/health" {
            return "ok";
        }
        return error(string `unknown route on ${self.baseUrl}: ${path}`);
    }
}

function fetchHealth(StatusClient statusClient) returns string|error {
    return statusClient->get("/health");
}

public function main() returns error? {
    StatusClient statusClient = new ("https://api.example.com");
    io:println(check fetchHealth(statusClient));
}
