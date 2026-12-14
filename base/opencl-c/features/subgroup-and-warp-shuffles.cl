#pragma OPENCL EXTENSION cl_khr_subgroups : enable

static int sum_subgroup4(int lane_value) {
    lane_value += sub_group_shuffle_down(lane_value, 2);
    lane_value += sub_group_shuffle_down(lane_value, 1);
    return lane_value;
}

__kernel void reduce_four_lanes(__global int *out) {
    int lane = (int)get_sub_group_local_id();
    int total = sum_subgroup4(lane + 1);
    if (lane == 0) {
        out[0] = total;
    }
}
