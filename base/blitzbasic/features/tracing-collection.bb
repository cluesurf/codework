Type Node
    Field label$
    Field link.Node
End Type

Local head.Node = New Node : head\label$ = "head"
Local mid.Node = New Node  : mid\label$ = "middle"
Local tail.Node = New Node : tail\label$ = "tail"
head\link = mid : mid\link = tail

Local orphanA.Node = New Node : orphanA\label$ = "A"
Local orphanB.Node = New Node : orphanB\label$ = "B"
orphanA\link = orphanB : orphanB\link = orphanA
Delete orphanA : Delete orphanB ; break & reclaim cycle
Print head\link\link\label$ ; tail survives
