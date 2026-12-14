// Bitmask flags: 4 = delete, 2 = write, 1 = read.
static const uint ROLE_VIEWER = 0u;
static const uint ROLE_EDITOR = 1u;
static const uint ROLE_ADMIN = 2u;

uint permissions(uint role) {
    uint mask = 0u;
    switch (role) {
        case ROLE_ADMIN:
            mask |= 4u;
        case ROLE_EDITOR:
            mask |= 2u;
        case ROLE_VIEWER:
            mask |= 1u;
            break;
        default:
            break;
    }
    return mask;
}

RWStructuredBuffer<uint> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    results[0] = permissions(ROLE_ADMIN);
    results[1] = permissions(ROLE_VIEWER);
}
