vim9script

const small: blob = 0z7F
const port: blob = 0zFFFF
const counter: number = 1000000000000
echo [len(small), len(port), v:sizeofnumber, counter]
