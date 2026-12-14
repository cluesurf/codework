let resolveName = async (name: string): string => name

let fetchGreeting = async (name: string): string => {
  let resolved = await resolveName(name)
  `Hello, ${resolved}!`
}

let run = async () => {
  let greeting = await fetchGreeting("Ada")
  assert(greeting == "Hello, Ada!")
  Console.log(greeting)
}

let _ = run()
