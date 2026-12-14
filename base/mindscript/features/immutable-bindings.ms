let FixedPort = type Enum [8080]
let port: FixedPort = 8080
let nextPort = port + 1

# Rejects values outside the single-value constant schema
let reassign = try(fun() -> Int do
  let check = fun(value: FixedPort) -> Int do value end
  return(check(9090))
end)

print([port, nextPort, reassign.ok])
