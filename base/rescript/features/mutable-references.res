let addFive = (cell: ref<int>): unit => {
  cell := cell.contents + 5
}

let total = ref(10)
addFive(total)

assert(total.contents == 15)
Console.log(total.contents)
