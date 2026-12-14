RWStructuredBuffer<int> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    const int port = 8080;
    int nextPort = port + 1;
    // port = 9090; // Compile error: cannot assign to const-qualified variable.
    results[0] = port;
    results[1] = nextPort;
}
