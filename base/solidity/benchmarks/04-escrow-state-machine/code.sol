// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract EscrowStateMachine {
    enum State {
        Created,
        Funded,
        Released,
        Refunded
    }

    error Unauthorized();
    error InvalidTransition(State current, State expected);
    error InvalidAmount(uint256 provided, uint256 expected);

    address public immutable buyer;
    address public immutable seller;
    address public immutable arbiter;
    uint256 public immutable amount;
    State public state;

    constructor(address buyerAddress, address sellerAddress, address arbiterAddress, uint256 escrowAmount) {
        buyer = buyerAddress;
        seller = sellerAddress;
        arbiter = arbiterAddress;
        amount = escrowAmount;
        state = State.Created;
    }

    function fund(uint256 depositAmount) external {
        if (state != State.Created) revert InvalidTransition(state, State.Created);
        if (msg.sender != buyer) revert Unauthorized();
        if (depositAmount != amount) revert InvalidAmount(depositAmount, amount);
        state = State.Funded;
    }

    function release() external {
        if (state != State.Funded) revert InvalidTransition(state, State.Funded);
        if (msg.sender != buyer && msg.sender != arbiter) revert Unauthorized();
        state = State.Released;
    }

    function refund() external {
        if (state != State.Funded) revert InvalidTransition(state, State.Funded);
        if (msg.sender != seller && msg.sender != arbiter) revert Unauthorized();
        state = State.Refunded;
    }
}
