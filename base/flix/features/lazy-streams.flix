def firstEvenNaturals(count: Int32): List[Int32] =
    DelayList.from(1)
        |> DelayList.filter(n -> Int32.modulo(n, 2) == 0)
        |> DelayList.take(count)
        |> DelayList.toList

def main(): Unit \ IO =
    println(firstEvenNaturals(4))
