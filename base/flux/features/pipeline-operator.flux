import "array"
import "strings"

trimStep = (v=<-) => strings.trimSpace(v: v)
splitStep = (v=<-) => strings.split(v: v, t: " ")
joinStep = (v=<-) => strings.joinStr(arr: v, v: " ")
titleStep = (v=<-) => strings.title(v: v)

formatted = " ada lovelace "
    |> trimStep()
    |> splitStep()
    |> joinStep()
    |> titleStep()

array.from(rows: [{ result: formatted }]) |> yield(name: "formatted")
