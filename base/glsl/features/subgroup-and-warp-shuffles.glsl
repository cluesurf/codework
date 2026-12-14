#version 460 core
#extension GL_KHR_shader_subgroup_shuffle_relative : require

float sumSubgroup4(float laneValue) {
    laneValue += subgroupShuffleDown(laneValue, 2u);
    laneValue += subgroupShuffleDown(laneValue, 1u);
    return laneValue; // lane 0 holds 10.0 for [1, 2, 3, 4]
}
