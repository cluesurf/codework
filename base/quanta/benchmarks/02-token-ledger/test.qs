import { Q_Asset } from "quantova/primitives";
import { TokenLedger } from "./code.qs";

contract TokenLedgerVerification {
  state {
    owner: Q_Address;
    alice: Q_Address;
    bob: Q_Address;
    total_supply: u128 limits(0..=1000000000000);
    vault: Q_Asset<QTOK>;
    balances: map<Q_Address, u128>;
  }

  invariant total_supply == vault.amount;

  genesis {
    owner = deployer;
    alice = deploy_params.alice;
    bob = deploy_params.bob;
    total_supply = 0;
  }

  entry test_mint_and_transfer(
    mint_order: MintOrder signed by owner,
    transfer_order: TransferOrder signed by alice
  )
    mints QTOK
    reads(owner, alice, bob)
    writes(total_supply, vault, balances)
  {
    guard mint_order.recipient == alice;
    guard mint_order.amount == 1000;
    let minted = mint_asset<QTOK>(mint_order.amount);
    vault.merge(minted);
    total_supply = checked(total_supply + mint_order.amount);
    balances[alice] = checked(balances[alice] + mint_order.amount);
    guard balances[alice] == 1000;
    guard total_supply == 1000;

    guard transfer_order.recipient == bob;
    guard transfer_order.amount == 350;
    guard balances[alice] >= transfer_order.amount;
    balances[alice] = checked(balances[alice] - transfer_order.amount);
    balances[bob] = checked(balances[bob] + transfer_order.amount);

    guard balances[alice] == 650;
    guard balances[bob] == 350;
    guard total_supply == 1000;
    emit LedgerVerified(balances[alice], balances[bob], total_supply);
  }

  entry test_rejects_overdraw(order: TransferOrder signed by alice)
    conserves QTOK
    reads(alice, bob, balances)
  {
    let available = balances[alice];
    guard order.amount > available;
    guard false;
    emit LedgerVerified(available, balances[bob], total_supply);
  }

  event LedgerVerified(alice_balance: u128, bob_balance: u128, supply: u128);
}
