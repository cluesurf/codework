#version 460 core
#extension GL_EXT_ray_query : require

layout(set = 0, binding = 0) uniform accelerationStructureEXT sceneBvh;

float traceShadowRay(vec3 origin, vec3 direction) {
    rayQueryEXT rq;
    rayQueryInitializeEXT(rq, sceneBvh, gl_RayFlagsTerminateOnFirstHitEXT, 0xFF, origin, 0.001, direction, 100.0);
    rayQueryProceedEXT(rq);
    return rayQueryGetIntersectionTypeEXT(rq, true) != gl_RayQueryCommittedIntersectionNoneEXT ? 1.0 : 0.0;
}
