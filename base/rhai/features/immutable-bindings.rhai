const port = 8080;
let nextPort = port + 1;

// Attempting `port = 9090;` is rejected because `port` is a constant.
print(port);     // 8080
print(nextPort); // 8081
