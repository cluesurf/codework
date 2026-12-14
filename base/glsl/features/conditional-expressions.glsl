#version 460 core

const int TIER_COLD = 0;
const int TIER_MILD = 1;
const int TIER_HOT = 2;

int classifyTemp(int temp) {
    int tier = (temp >= 30) ? TIER_HOT : ((temp >= 15) ? TIER_MILD : TIER_COLD);
    return tier;
}
