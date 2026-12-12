
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IPool {
    function flashLoanSimple(
        address receiverAddress,
        address asset,
        uint256 amount,
        bytes calldata params,
        uint16 referralCode
    ) external;
}

interface IERC20 {
    function approve(address spender, uint256 amount)
        external returns (bool);
}

contract FlashLoanTest {
    address public owner;

    address public constant POOL =
        0xBfC91D59fdAA134A4ED45f7B584cAf96D7792Eff;

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    function startFlashLoan(
        address asset,
        uint256 amount
    ) external onlyOwner {
        IPool(POOL).flashLoanSimple(
            address(this),
            asset,
            amount,
            "",
            0
        );
    }

    function executeOperation(
        address asset,
        uint256 amount,
        uint256 premium,
        address initiator,
        bytes calldata
    ) external returns (bool) {
        require(msg.sender == POOL, "Only Aave");
        require(initiator == address(this), "Bad initiator");

        uint256 repayment = amount + premium;

        require(
            IERC20(asset).approve(POOL, repayment),
            "Approve failed"
        );

        return true;
    }
}
