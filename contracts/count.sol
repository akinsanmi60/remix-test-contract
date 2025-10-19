// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

contract Counter {
    uint256 private count; // default value is 0

    // Returns the current count
    function getCount() public view returns (uint256) {
        return count;
    }

    // Increments the count by 1
    function increment() public {
        count += 1; // costs a small, fixed amount of gas
    }

    // Decrements the count by 1
    function decrement() public {
        require(count > 0, "Counter: cannot decrement below zero");
        count -= 1; // costs a small, fixed amount of gas
    }

    //This Contract:

    //count is private - cannot be read directly from outside the contract
    //Requires getCount() function to read the value
    //More explicit access control

    //Functions use public visibility
    //Can be called both externally and internally
}
