import { Q_Asset } from "quantova/primitives";
contract Bank {
  state {
    owner: Q_Address;
    vault: Q_Asset<QTOV>;
    balance: u128;
  }
  genesis {
    owner = deployer;
  }
  entry deposit(funds: Q_Asset<QTOV>)
    conserves QTOV
    writes(vault, balance)
  {
    guard in_asset == native;
    balance += funds.amount;
    vault.merge(funds);
    emit Deposited(caller, funds.amount);
  }
  event Deposited(from_addr: Q_Address, amount: u128);
}
