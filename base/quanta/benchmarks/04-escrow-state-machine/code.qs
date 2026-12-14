import { Q_Asset } from "quantova/primitives";

contract EscrowStateMachine {
  state {
    buyer: Q_Address;
    seller: Q_Address;
    arbiter: Q_Address;
    escrow_amount: u128 limits(1..=1000000000000);
    status: u8 limits(0..=3);
    vault: Q_Asset<QTOV>;
  }

  genesis {
    buyer = deploy_params.buyer;
    seller = deploy_params.seller;
    arbiter = deploy_params.arbiter;
    escrow_amount = deploy_params.escrow_amount;
    status = 0;
  }

  entry fund(funds: Q_Asset<QTOV>, order: FundOrder signed by buyer)
    conserves QTOV
    reads(buyer, escrow_amount)
    writes(status, vault)
  {
    guard in_asset == native;
    guard status == 0;
    guard funds.amount == escrow_amount;
    guard order.expected_amount == escrow_amount;
    vault.merge(funds);
    status = 1;
    emit EscrowFunded(buyer, escrow_amount);
  }

  entry release_by_buyer(order: ReleaseOrder signed by buyer)
    conserves QTOV
    reads(buyer, seller, escrow_amount)
    writes(status, vault)
  {
    guard status == 1;
    let payout = vault.split(escrow_amount);
    status = 2;
    send(seller, payout);
    emit EscrowReleased(seller, escrow_amount);
  }

  entry release_by_arbiter(order: ReleaseOrder signed by arbiter)
    conserves QTOV
    reads(arbiter, seller, escrow_amount)
    writes(status, vault)
  {
    guard status == 1;
    let payout = vault.split(escrow_amount);
    status = 2;
    send(seller, payout);
    emit EscrowReleased(seller, escrow_amount);
  }

  entry refund_by_seller(order: RefundOrder signed by seller)
    conserves QTOV
    reads(seller, buyer, escrow_amount)
    writes(status, vault)
  {
    guard status == 1;
    let payout = vault.split(escrow_amount);
    status = 3;
    send(buyer, payout);
    emit EscrowRefunded(buyer, escrow_amount);
  }

  entry refund_by_arbiter(order: RefundOrder signed by arbiter)
    conserves QTOV
    reads(arbiter, buyer, escrow_amount)
    writes(status, vault)
  {
    guard status == 1;
    let payout = vault.split(escrow_amount);
    status = 3;
    send(buyer, payout);
    emit EscrowRefunded(buyer, escrow_amount);
  }

  event EscrowFunded(buyer: Q_Address, amount: u128);
  event EscrowReleased(seller: Q_Address, amount: u128);
  event EscrowRefunded(buyer: Q_Address, amount: u128);
}
