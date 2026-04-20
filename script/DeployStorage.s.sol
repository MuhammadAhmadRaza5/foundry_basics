// SPDX-License-Identifier: MIT

pragma solidity ^0.8.0;

import "../src/Storage.sol";
import {Script} from "forge-std/Script.sol";

contract DeployStorage is Script {
    function run() public {
        vm.startBroadcast();
        new Storage();
        vm.stopBroadcast();
    }
}