[main() : void ->
  let left := symbol!("ready"),
      right := symbol!("ready"),
      other := symbol!("paused") in
    printf("same=~A diff=~A\n", left = right, left != other)]
