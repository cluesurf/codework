interface IGreeter {
    uint greet(uint nameId);
};

class FriendlyGreeter : IGreeter {
    uint greetingPrefix;

    uint greet(uint nameId) {
        return greetingPrefix + nameId;
    }
};

uint invokeGreeter(IGreeter greeter, uint nameId) {
    return greeter.greet(nameId);
}

RWStructuredBuffer<uint> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    FriendlyGreeter friendly;
    friendly.greetingPrefix = 100u;
    results[0] = invokeGreeter(friendly, 42u);
}
