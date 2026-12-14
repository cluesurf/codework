// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

import "./code.sol";

contract EscrowActor {
    function fund(EscrowStateMachine escrow, uint256 depositAmount) external {
        escrow.fund(depositAmount);
    }

    function release(EscrowStateMachine escrow) external {
        escrow.release();
    }

    function refund(EscrowStateMachine escrow) external {
        escrow.refund();
    }
}

contract EscrowStateMachineTest {
    function testReleasePathAndTerminalInvariant() external {
        EscrowActor buyer = new EscrowActor();
        EscrowActor seller = new EscrowActor();
        EscrowActor arbiter = new EscrowActor();
        EscrowActor outsider = new EscrowActor();

        EscrowStateMachine escrow = new EscrowStateMachine(
            address(buyer),
            address(seller),
            address(arbiter),
            500
        );
        require(escrow.state() == EscrowStateMachine.State.Created, "must start Created");

        bool prematureReleaseReverted = false;
        try buyer.release(escrow) {
        } catch {
            prematureReleaseReverted = true;
        }
        require(prematureReleaseReverted, "cannot release before funding");

        bool wrongCallerFundReverted = false;
        try outsider.fund(escrow, 500) {
        } catch {
            wrongCallerFundReverted = true;
        }
        require(wrongCallerFundReverted, "only buyer may fund");

        buyer.fund(escrow, 500);
        require(escrow.state() == EscrowStateMachine.State.Funded, "must enter Funded");

        bool sellerReleaseReverted = false;
        try seller.release(escrow) {
        } catch {
            sellerReleaseReverted = true;
        }
        require(sellerReleaseReverted, "seller cannot release");

        buyer.release(escrow);
        require(escrow.state() == EscrowStateMachine.State.Released, "must enter Released");

        bool postTerminalRefundReverted = false;
        try arbiter.refund(escrow) {
        } catch {
            postTerminalRefundReverted = true;
        }
        require(postTerminalRefundReverted, "terminal Released must reject refund");
    }

    function testRefundPath() external {
        EscrowActor buyer = new EscrowActor();
        EscrowActor seller = new EscrowActor();
        EscrowActor arbiter = new EscrowActor();

        EscrowStateMachine escrow = new EscrowStateMachine(
            address(buyer),
            address(seller),
            address(arbiter),
            250
        );
        buyer.fund(escrow, 250);
        arbiter.refund(escrow);
        require(escrow.state() == EscrowStateMachine.State.Refunded, "must enter Refunded");

        bool postTerminalReleaseReverted = false;
        try buyer.release(escrow) {
        } catch {
            postTerminalReleaseReverted = true;
        }
        require(postTerminalReleaseReverted, "terminal Refunded must reject release");
    }
}
