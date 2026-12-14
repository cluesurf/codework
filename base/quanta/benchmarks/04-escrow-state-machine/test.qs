import { Q_Asset } from "quantova/primitives";
import { EscrowStateMachine } from "./code.qs";

contract EscrowStateMachineVerification {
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
    escrow_amount = 500;
    status = 0;
  }

  entry verify_release_lifecycle(
    funds: Q_Asset<QTOV>,
    fund_order: FundOrder signed by buyer,
    release_order: ReleaseOrder signed by buyer
  )
    conserves QTOV
    reads(buyer, seller, escrow_amount)
    writes(status, vault)
  {
    guard status == 0;
    guard funds.amount == escrow_amount;
    guard fund_order.expected_amount == escrow_amount;
    vault.merge(funds);
    status = 1;
    guard status == 1;
    guard release_order.confirm == true;
    let payout = vault.split(escrow_amount);
    status = 2;
    guard status == 2;
    send(seller, payout);
    emit EscrowTransitionVerified(status, escrow_amount);
  }

  entry verify_refund_lifecycle(
    funds: Q_Asset<QTOV>,
    fund_order: FundOrder signed by buyer,
    refund_order: RefundOrder signed by arbiter
  )
    conserves QTOV
    reads(buyer, arbiter, escrow_amount)
    writes(status, vault)
  {
    guard status == 0;
    guard funds.amount == escrow_amount;
    guard fund_order.expected_amount == escrow_amount;
    vault.merge(funds);
    status = 1;
    guard status == 1;
    guard refund_order.confirm == true;
    let payout = vault.split(escrow_amount);
    status = 3;
    guard status == 3;
    send(buyer, payout);
    emit EscrowTransitionVerified(status, escrow_amount);
  }

  event EscrowTransitionVerified(terminal_status: u8, amount: u128);
}
