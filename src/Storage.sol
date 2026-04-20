// SPDX-License-Identifier: MIT

pragma solidity ^0.8.0;

contract Storage{
    uint256 public counter;

    function increment() public {
        counter += 1;
    }

    function decrement() public {
        counter -= 1;
    }

}