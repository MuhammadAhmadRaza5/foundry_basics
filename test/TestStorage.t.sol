// SPDX-License-Identifier: MIT

pragma solidity ^0.8.0;

import {Test} from "forge-std/Test.sol";
import "../src/Storage.sol";

contract StorageTest is Test {
    Storage public storageContract;

    function setUp() public {
        storageContract = new Storage();
    }

    function testInitialCounter() public {
        assertEq(storageContract.counter(), 0);
    }

    function testIncrement() public {
        storageContract.increment();
        assertEq(storageContract.counter(), 1);
    }

    function testDecrement() public {
        storageContract.increment(); // Increment first to avoid underflow
        storageContract.decrement();
        assertEq(storageContract.counter(), 0);
    }
}