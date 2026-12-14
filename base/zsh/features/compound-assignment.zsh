integer callCounter=0
typeset -a counts=(10 20 30)

getIndex() {
  (( callCounter++ ))
  (( 2 ))
}
functions -M getIndex 0 0

bumpSlot() {
  (( counts[getIndex()] += 5 ))
}

bumpSlot
print -r -- "counts=(${counts[*]}) calls=$callCounter"
