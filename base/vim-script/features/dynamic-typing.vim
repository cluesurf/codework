vim9script

var slot: any = 10
var numeric = slot + 5
slot = 'ten'
var textLen = strlen(slot)
echo [numeric, textLen]
