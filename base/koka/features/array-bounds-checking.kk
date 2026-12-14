pub fun read-at(nums : vector<int>, index : int) : exn int
  nums[index]

pub fun main()
  val nums = vector([10, 20, 30])
  println(read-at(nums, 2))
  match try({ read-at(nums, 5) })
    Ok(value) -> println(value)
    Error(err) -> println("bounds error: " ++ err.message)
