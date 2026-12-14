// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script} from "forge-std/Script.sol";

import {BoxV2} from "../src/BoxV2.sol";

contract UpgradeBox is Script {

    function run() external {

        // Sepolia par deploy hue proxy ka address environment se aata hai.
        // Pehle export karo: export PROXY_ADDRESS=0x...tumhara_proxy...
        address proxyAddress = vm.envAddress("PROXY_ADDRESS");

        vm.startBroadcast();

        // 1. Deploy new V2 implementation
        BoxV2 newImplementation = new BoxV2();

        // 2. Connect to existing Proxy
        BoxV2 proxy = BoxV2(proxyAddress);

        // 3. Upgrade Proxy and initialize V2
        proxy.upgradeToAndCall(
            address(newImplementation),
            abi.encodeCall(
                BoxV2.initializeV2,
                ("Hello from Box V2")
            )
        );

        vm.stopBroadcast();
    }
}
