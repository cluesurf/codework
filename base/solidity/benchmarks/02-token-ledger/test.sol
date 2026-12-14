// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

import "./code.sol";

contract LedgerActor {
    function doMint(TokenLedger ledger, address to, uint256 amount) external {
        ledger.mint(to, amount);
    }

    function doTransfer(TokenLedger ledger, address to, uint256 amount) external returns (bool) {
        return ledger.transfer(to, amount);
    }
}

contract TokenLedgerTest {
    function testMintTransferAndConservation() external {
        TokenLedger ledger = new TokenLedger();
        LedgerActor alice = new LedgerActor();
        LedgerActor bob = new LedgerActor();

        ledger.mint(address(alice), 1000);
        require(ledger.balance_of(address(alice)) == 1000, "alice initial balance");
        require(ledger.totalSupply() == 1000, "supply after mint");

        bool ok = alice.doTransfer(ledger, address(bob), 350);
        require(ok, "transfer returned false");
        require(ledger.balance_of(address(alice)) == 650, "alice post-transfer balance");
        require(ledger.balance_of(address(bob)) == 350, "bob post-transfer balance");
        require(ledger.totalSupply() == 1000, "supply conservation");
    }

    function testRejectsUnderflowAndUnauthorizedMint() external {
        TokenLedger ledger = new TokenLedger();
        LedgerActor alice = new LedgerActor();
        LedgerActor bob = new LedgerActor();

        ledger.mint(address(alice), 100);

        bool underflowReverted = false;
        try alice.doTransfer(ledger, address(bob), 101) {
            underflowReverted = false;
        } catch {
            underflowReverted = true;
        }
        require(underflowReverted, "underflow must revert");
        require(ledger.balance_of(address(alice)) == 100, "alice balance unchanged");
        require(ledger.balance_of(address(bob)) == 0, "bob balance unchanged");

        bool mintReverted = false;
        try alice.doMint(ledger, address(alice), 50) {
            mintReverted = false;
        } catch {
            mintReverted = true;
        }
        require(mintReverted, "unauthorized mint must revert");
    }
}
