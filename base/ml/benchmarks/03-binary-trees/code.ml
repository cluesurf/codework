(* Binary trees benchmark in classic ML (Poly/ML) *)
structure Code = struct
  datatype tree = Leaf | Node of tree * tree

  fun makeTree depth =
    if depth <= 0 then Leaf
    else Node (makeTree (depth - 1), makeTree (depth - 1))

  fun checkTree Leaf = (1 : LargeInt.int)
    | checkTree (Node (left, right)) = 1 + checkTree left + checkTree right

  fun pow2 n =
    if n <= 0 then (1 : LargeInt.int)
    else LargeInt.fromInt 2 * pow2 (n - 1)

  fun runBinaryTrees (maxDepth : int) : string list =
    let
      val minDepth = 4
      val effectiveMax = if maxDepth > minDepth + 2 then maxDepth else minDepth + 2
      val stretchDepth = effectiveMax + 1

      val stretchCheck = checkTree (makeTree stretchDepth)
      val firstLine =
        "stretch tree of depth " ^ Int.toString stretchDepth ^
        "\t check: " ^ LargeInt.toString stretchCheck

      val longLived = makeTree effectiveMax

      fun sumTrees (0, _, acc) = acc
        | sumTrees (n, depth, acc) = sumTrees (n - 1, depth, acc + checkTree (makeTree depth))

      fun sweep (depth, acc) =
        if depth > effectiveMax then rev acc
        else
          let
            val count = pow2 (effectiveMax - depth + minDepth)
            val total = sumTrees (LargeInt.toInt count, depth, 0)
            val line =
              LargeInt.toString count ^ "\t trees of depth " ^
              Int.toString depth ^ "\t check: " ^ LargeInt.toString total
          in
            sweep (depth + 2, line :: acc)
          end

      val middleLines = sweep (minDepth, [])
      val lastLine =
        "long lived tree of depth " ^ Int.toString effectiveMax ^
        "\t check: " ^ LargeInt.toString (checkTree longLived)
    in
      (firstLine :: middleLines) @ [lastLine]
    end
end
