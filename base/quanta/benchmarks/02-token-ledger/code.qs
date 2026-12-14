import { Q_Asset } from "quantova/primitives";

contract TokenLedger {
  state {
    owner: Q_Address;
    total_supply: u128 limits(0..=1000000000000);
    vault: Q_Asset<QTOK>;
    balances: map<Q_Address, u128>;
  }

  invariant total_supply == vault.amount;

  genesis {
    owner = deployer;
    total_supply = 0;
  }

  entry mint(order: MintOrder signed by owner)
    mints QTOK
    reads(owner)
    writes(total_supply, vault, balances)
  {
    guard order.amount > 0;
    let created = mint_asset<QTOK>(order.amount);
    vault.merge(created);
    total_supply = checked(total_supply + order.amount);
    let prior = balances[order.recipient];
    balances[order.recipient] = checked(prior + order.amount);
    emit Minted(order.recipient, order.amount, total_supply);
  }

  entry transfer(order: TransferOrder signed by order.sender)
    conserves QTOK
    writes(balances)
  {
    guard order.amount > 0;
    let sender_balance = balances[order.sender];
    guard sender_balance >= order.amount;
    balances[order.sender] = checked(sender_balance - order.amount);
    let recipient_balance = balances[order.recipient];
    balances[order.recipient] = checked(recipient_balance + order.amount);
    emit Transferred(order.sender, order.recipient, order.amount);
  }

  entry balance_of(account: Q_Address)
    reads(balances)
  {
    let current = balances[account];
    emit BalanceQueried(account, current);
  }

  event Minted(recipient: Q_Address, amount: u128, supply: u128);
  event Transferred(sender: Q_Address, recipient: Q_Address, amount: u128);
  event BalanceQueried(account: Q_Address, balance: u128);
}
