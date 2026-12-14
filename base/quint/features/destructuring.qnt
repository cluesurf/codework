module destructuring {
  type Point = Point({ x: int, y: int })
  type ScorePair = ScorePair((str, int))

  pure def unpackPoint(pt: Point): (int, int) =
    match pt {
      | Point(coords) => (coords.x, coords.y)
    }

  pure def unpackPair(entry: ScorePair): (str, int) =
    match entry {
      | ScorePair(pair) => (pair._1, pair._2)
    }

  run destructuringTest = {
    val pt = unpackPoint(Point({ x: 3, y: 4 }))
    val rec = unpackPair(ScorePair(("Ada", 42)))
    assert(pt._1 == 3 and pt._2 == 4 and rec._1 == "Ada" and rec._2 == 42)
  }
}
