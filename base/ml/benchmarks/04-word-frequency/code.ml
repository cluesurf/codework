(* Word frequency counter in classic ML (Poly/ML) *)
structure Code = struct
  fun hashString (s : string) : word =
    let
      val len = String.size s
      fun loop (i, h) =
        if i >= len then h
        else
          let
            val b = Word.fromInt (Char.ord (String.sub (s, i)))
          in
            loop (i + 1, Word.xorb (h * 0w16777619, b))
          end
    in
      loop (0, 0w2166136261)
    end

  fun mergeSort cmp =
    let
      fun merge ([], ys) = ys
        | merge (xs, []) = xs
        | merge (x :: xs, y :: ys) =
            if cmp (x, y) then x :: merge (xs, y :: ys)
            else y :: merge (x :: xs, ys)
      fun split ([], a, b) = (a, b)
        | split ([x], a, b) = (x :: a, b)
        | split (x :: y :: rest, a, b) = split (rest, x :: a, y :: b)
      fun sort [] = []
        | sort [x] = [x]
        | sort xs =
            let val (a, b) = split (xs, [], [])
            in merge (sort a, sort b)
            end
    in
      sort
    end

  fun countWords (raw : Word8Vector.vector, topN : int) : string list =
    let
      val capacity = 131072
      val mask = Word.fromInt (capacity - 1)
      val buckets = Array.array (capacity, [] : (string * int) list)
      val totalWords = ref 0

      fun insertWord word =
        let
          val idx = Word.toInt (Word.andb (hashString word, mask))
          fun update [] = [(word, 1)]
            | update ((k, v) :: rest) =
                if k = word then (k, v + 1) :: rest
                else (k, v) :: update rest
        in
          Array.update (buckets, idx, update (Array.sub (buckets, idx)));
          totalWords := !totalWords + 1
        end

      val len = Word8Vector.length raw
      fun scan (i, current : char list) =
        if i >= len then
          (case current of
             [] => ()
           | cs => insertWord (String.implode (rev cs)))
        else
          let
            val b = Word8.toInt (Word8Vector.sub (raw, i))
          in
            if b >= 65 andalso b <= 90 then
              scan (i + 1, Char.chr (b + 32) :: current)
            else if b >= 97 andalso b <= 122 then
              scan (i + 1, Char.chr b :: current)
            else
              (case current of
                 [] => scan (i + 1, [])
               | cs => (insertWord (String.implode (rev cs)); scan (i + 1, [])))
          end

      val () = scan (0, [])

      val allEntries = Array.foldl (fn (bucket, acc) => bucket @ acc) [] buckets
      val sorted = mergeSort (fn ((w1, c1), (w2, c2)) =>
        if c1 <> c2 then c1 > c2 else w1 < w2) allEntries

      fun take (0, _) = []
        | take (_, []) = []
        | take (n, x :: xs) = x :: take (n - 1, xs)

      val limit = if topN < 0 then 0 else topN
      val topLines = map (fn (w, c) => w ^ " " ^ Int.toString c) (take (limit, sorted))
      val summary = "total " ^ Int.toString (!totalWords) ^ " unique " ^ Int.toString (length sorted)
    in
      topLines @ [summary]
    end
end
