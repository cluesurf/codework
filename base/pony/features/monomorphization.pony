primitive SpecializedMath
  fun add_pair[T: Real[T] val](left: T, right: T): T =>
    left + right

  fun byte_size[T: Real[T] val](): USize =>
    iftype T <: I32 then
      4
    elseif T <: F64 then
      8
    else
      0
    end

actor Main
  new create(env: Env) =>
    let sum_i32 = SpecializedMath.add_pair[I32](4, 7)
    let sum_f64 = SpecializedMath.add_pair[F64](1.5, 3.0)
    env.out.print(sum_i32.string() + " (" + SpecializedMath.byte_size[I32]().string() + "B)")
    env.out.print(sum_f64.string() + " (" + SpecializedMath.byte_size[F64]().string() + "B)")
