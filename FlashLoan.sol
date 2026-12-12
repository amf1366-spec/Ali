
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract FlashLoanTest {
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    function getOwner() external view returns (address) {
        return owner;
    }
}
