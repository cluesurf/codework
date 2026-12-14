// Embed CUE in a Go host via cuelang.org/go/cue/cuecontext:
//   ctx := cuecontext.New()
//   val := ctx.CompileString("left: 6, right: 7, result: left * right")
//   answer, _ := val.LookupPath(cue.ParsePath("result")).Int64() // 42
left:   6
right:  7
result: left * right // 42
