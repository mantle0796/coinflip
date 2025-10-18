// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract SimpleCoinFlip {
    address public owner;

    event BetPlaced(address indexed player, uint256 amount, bool playerChoice, bool flipResult, bool won);

    constructor() {
        owner = msg.sender;
    }

    // Allow contract to receive Ether
    receive() external payable {}

    /// @notice Player flips a coin. choice = true (heads), false (tails)
    function flip(bool choice) external payable {
        require(msg.value > 0, "Bet must be > 0");
        require(address(this).balance >= msg.value * 2, "Not enough balance in contract to pay if you win");

        // Pseudo-random coin flip (not secure!)
        uint256 random = uint256(keccak256(abi.encodePacked(block.timestamp, msg.sender, block.prevrandao))) % 2;
        bool flipResult = (random == 1); // true = heads, false = tails

        bool won = (flipResult == choice);

        if (won) {
            // player wins double
            payable(msg.sender).transfer(msg.value * 2);
        }

        emit BetPlaced(msg.sender, msg.value, choice, flipResult, won);
    }

    /// @notice Deposit Ether to the contract
    function deposit() external payable {}

    /// @notice Withdraw Ether (only owner)
    function withdraw(uint256 amount) external {
        require(msg.sender == owner, "Only owner can withdraw");
        require(amount <= address(this).balance, "Not enough balance");
        payable(owner).transfer(amount);
    }

    /// @notice Check contract balance
    function getBalance() external view returns (uint256) {
        return address(this).balance;
    }
}

