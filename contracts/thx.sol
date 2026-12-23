// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract StablePayment {
    address public owner;
    IERC20 public token;
    bool public success;
    event PayReceived(address indexed payer, uint256 amount, string orderId);

    constructor(address tokenAddres) {
        owner = msg.sender;
        token = IERC20(tokenAddres);
    }

    function pay(uint256 amount, string calldata orderId) external {
        require(amount > 0, "invalid value");

        success = token.transferFrom(msg.sender, owner, amount);

        emit PayReceived(msg.sender, amount, orderId);
    }
}
