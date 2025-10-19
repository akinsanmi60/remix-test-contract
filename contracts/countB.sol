// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

contract Counter {
    uint256 public count; // Tracks the current count value, publicly accessible

    // @dev Increases the count by 1
    // This function has no restrictions and will always increment the counter
    function increment() external {
        count++;
    }

    // @dev Decreases the count by 1
    // @notice Prevents underflow by ensuring count doesn't go below zero
    // @throws error if count is already at zero
    function decrement() external {
        require(count > 0, "Cannot decrement below zero");
        count--;
    }

    //This Contract:

    //ccount is public - automatically generates a getter function
    //Can read count directly without calling a function
    //More convenient for external callers

    //Functions use external visibility
    //More gas efficient for external calls
    //Cannot be called from within the contract
}
