<cfscript>
string function connect(required string host, required numeric port, required boolean tls) {
    var scheme = tls ? "https" : "http";
    return "#scheme#://#host#:#port#";
}

writeOutput(connect(tls=true, port=443, host="example.com"));
</cfscript>
