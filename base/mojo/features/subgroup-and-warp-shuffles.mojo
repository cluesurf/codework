from std.gpu.primitives import warp


fn sum_subgroup4(var lane_value: Float32) -> Float32:
    # Exchanges register values directly across 4 warp lanes without shared memory.
    lane_value += warp.shuffle_down(lane_value, 2)
    lane_value += warp.shuffle_down(lane_value, 1)
    return lane_value
