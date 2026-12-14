// Fuse producer blur_x into consumer blur_y's y-loop via the transform dialect
module attributes {transform.with_named_sequence} {
  transform.named_sequence @schedule_blur(%root: !transform.any_op) {
    %blur_x = transform.structured.match attributes{stage = "blur_x"} in %root
      : (!transform.any_op) -> !transform.any_op
    %blur_y = transform.structured.match attributes{stage = "blur_y"} in %root
      : (!transform.any_op) -> !transform.any_op
    %tiled_y, %y_loop = transform.structured.tile_using_for %blur_y tile_sizes [1, 0]
      : (!transform.any_op) -> (!transform.any_op, !transform.any_op)
    %fused_x, %new_loop = transform.structured.fuse_into_containing_op %blur_x into %y_loop
      : (!transform.any_op, !transform.any_op) -> (!transform.any_op, !transform.any_op)
    transform.yield
  }
}
