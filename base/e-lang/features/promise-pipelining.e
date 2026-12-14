def bank {
    to getAccount(id :int) {
        return def account {
            to getBalance() :int { return 250 }
        }
    }
}

def pAccount := bank <- getAccount(1)
def pBalance := pAccount <- getBalance()
when (pBalance) -> {
    println(pBalance)
}
