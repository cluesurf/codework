open System
open System.Reflection

[<AttributeUsage(AttributeTargets.Method)>]
type RouteAttribute(path: string) =
    inherit Attribute()
    member _.Path = path

type HealthController =
    [<Route("/health")>]
    static member HealthCheck() = "ok"

let methodInfo = typeof<HealthController>.GetMethod("HealthCheck")
let route = methodInfo.GetCustomAttribute<RouteAttribute>()
printfn "%s" route.Path
