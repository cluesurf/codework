import { Q_Asset } from "quantova/primitives";

contract Vault {
  state {
    vault: Q_Asset<QTOV>;
    balance: u128;
  }

  entry deposit(funds: Q_Asset<QTOV>)
    conserves QTOV
    writes(vault, balance)
  {
    guard in_asset == native;
    balance = checked(balance + funds.amount);
    vault.merge(funds);
  }

  // Non-payable entry rejects nonzero native value transfers
  entry ping() -> u64 {
    return 1;
  }
}
