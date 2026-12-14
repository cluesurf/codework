import ballerina/io;

function httpLabel(int code) returns string {
    match code {
        200 => { return "ok"; }
        404 => { return "not_found"; }
        500 => { return "server_error"; }
        _ => { return "other"; }
    }
}

public function main() {
    io:println(httpLabel(200));
    io:println(httpLabel(404));
    io:println(httpLabel(418));
}
