#version 460 core
#extension GL_EXT_shader_explicit_arithmetic_types : require

void inspectSuffixes() {
    uint small = 255u;
    int64_t wide = 1000L;
    float ratio = 0.5f;
    double precise = 0.5lf;
    bool valid = (small == 255u) && (wide == 1000L) && (ratio == float(precise));
}
