#version 460 core
#extension GL_KHR_memory_scope_semantics : require

layout(std430, binding = 0) coherent buffer Channel {
    uint payload;
    uint ready;
};

void publish() {
    payload = 42u;
    atomicStore(ready, 1u, gl_ScopeDevice, gl_StorageSemanticsBuffer, gl_SemanticsRelease);
}

uint consume() {
    while (atomicLoad(ready, gl_ScopeDevice, gl_StorageSemanticsBuffer, gl_SemanticsAcquire) == 0u) {}
    return payload; // guaranteed 42u
}
