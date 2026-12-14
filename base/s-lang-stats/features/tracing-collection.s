head <- list(name = "head", nextNode = list(name = "middle", nextNode = list(name = "tail")))

orphanA <- new.env(parent = emptyenv())
orphanB <- new.env(parent = emptyenv())
orphanA$peer <- orphanB
orphanB$peer <- orphanA
rm(orphanA, orphanB)

gc()
head$nextNode$nextNode$name
