
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script} from "forge-std/Script.sol";

import {BoxV1} from "../src/BoxV1.sol";

import {ERC1967Proxy} from
    "@openzeppelin/contracts/proxy/ERC1967/ERC1967Proxy.sol";

contract DeployBox is Script {

    function run() external returns (address) {

        vm.startBroadcast();

        // 1. Deploy Implementation
        BoxV1 implementation = new BoxV1();

        // 2. Encode initialize function
        bytes memory initData = abi.encodeCall(
            BoxV1.initialize,
            (msg.sender, 100)
        );

        // 3. Deploy Proxy and initialize it
        ERC1967Proxy proxy = new ERC1967Proxy(
            address(implementation),
            initData
        );

        vm.stopBroadcast();

        return address(proxy);
    }
}
