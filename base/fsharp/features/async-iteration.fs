open System.Collections.Generic
open System.Threading.Tasks

let countUp limit =
    { new IAsyncEnumerable<int> with
        member _.GetAsyncEnumerator(_) =
            let mutable current = 0
            { new IAsyncEnumerator<int> with
                member _.Current = current
                member _.MoveNextAsync() =
                    if current < limit then
                        current <- current + 1
                        ValueTask<bool>(true)
                    else ValueTask<bool>(false)
                member _.DisposeAsync() = ValueTask() } }

let sumAsyncStream limit =
    task {
        let mutable total = 0
        let enumerator = (countUp limit).GetAsyncEnumerator()
        let mutable hasNext = true
        while hasNext do
            let! moved = enumerator.MoveNextAsync()
            if moved then total <- total + enumerator.Current
            else hasNext <- false
        do! enumerator.DisposeAsync()
        return total
    }

printfn "%d" (sumAsyncStream 3).Result
printfn "%d" (sumAsyncStream 0).Result
