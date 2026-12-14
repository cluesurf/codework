var level = 1

let readSnapshot = { [level] in level }
let readLive = { level }

level = 9
print(readSnapshot())
print(readLive())
