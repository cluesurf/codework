// Shader Model 6.5 inline ray query against a hardware BVH.
RaytracingAccelerationStructure sceneBvh : register(t0);
RWStructuredBuffer<float> visibilityOut : register(u0);

float traceShadowRay(float3 origin, float3 direction) {
    RayDesc ray;
    ray.Origin = origin;
    ray.Direction = direction;
    ray.TMin = 0.001f;
    ray.TMax = 1000.0f;

    RayQuery<RAY_FLAG_ACCEPT_FIRST_HIT_AND_END_SEARCH> query;
    query.TraceRayInline(sceneBvh, RAY_FLAG_NONE, 0xFFu, ray);
    query.Proceed();
    return (query.CommittedStatus() == COMMITTED_TRIANGLE_HIT) ? 1.0f : 0.0f;
}

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    visibilityOut[0] = traceShadowRay(float3(0.0f, 0.0f, 0.0f), float3(0.0f, 0.0f, -1.0f));
}
