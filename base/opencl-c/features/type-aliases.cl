typedef float2 Point2D;

static float manhattan(Point2D p) {
    return fabs(p.x) + fabs(p.y);
}

__kernel void type_aliases_demo(__global float *out) {
    if (get_global_id(0) == 0) {
        float2 raw_pair = (float2)(3.0f, 4.0f);
        out[0] = manhattan(raw_pair);
    }
}
