#Requires AutoHotkey v2.0

AddTenLocally(amount) {
    amount := amount + 10
    return amount
}

price := 50
updated := AddTenLocally(price)
; updated == 60, price == 50
