colors:list<string> := list<string>("red", "green", "blue")

[allowed(c:string) : boolean -> (c = "blue")]

[solveColor() : string ->
  let chosen := "" in
    (for c in colors
       (choice(),
        chosen := c,
        if allowed(chosen) (commit(), break(chosen))
        else backtrack()),
     chosen)] // "blue"
