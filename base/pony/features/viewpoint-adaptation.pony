class DataBox
  let payload: Array[I64] = [as I64: 10]

primitive Reader
  fun read_first(readonly_box: DataBox box): I64 =>
    // Viewpoint adaptation turns `box->Array[I64] ref` into `Array[I64] box`.
    // readonly_box.payload.push(20) // compile error: box receiver cannot call ref push
    try
      readonly_box.payload(0)?
    else
      0
    end

actor Main
  new create(env: Env) =>
    let data = DataBox
    env.out.print(Reader.read_first(data).string()) // 10
