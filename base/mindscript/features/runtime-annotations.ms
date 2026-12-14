# /health
let healthCheck = fun() -> Str do
  return("ok")
end

let routePath = fun(handler: Any) -> Str? do
  return(noteGet(handler))
end

print(routePath(healthCheck))
