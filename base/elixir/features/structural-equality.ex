defmodule TreeNode do
  defstruct [:label, :children]

  def compare do
    first = %TreeNode{label: "a", children: [1, 2]}
    second = %TreeNode{label: "a", children: [1, 2]}
    different = %TreeNode{label: "a", children: [1, 3]}
    {first == second, first == different}
  end
end
