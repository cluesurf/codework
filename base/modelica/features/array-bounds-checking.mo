package BoundsDemo
  function readAt
    input Integer nums[:];
    input Integer index;
    output Integer value;
  algorithm
    // Modelica checks 1 <= index <= size(nums, 1) and traps out-of-bounds access
    value := nums[index];
  end readAt;

  model Check
    constant Integer nums[3] = {10, 20, 30};
    constant Integer valid = readAt(nums, 3); // 30 (1-based index)
  end Check;
end BoundsDemo;
