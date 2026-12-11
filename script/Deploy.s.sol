// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

import {Script} from "forge-std/Script.sol";
import {console2} from "forge-std/console2.sol";
import {Counter} from "../src/Counter.sol";

/// @notice Deploys Counter using the signer selected by Foundry's CLI options.
contract Deploy is Script {
    function run() external returns (Counter counter) {
        // Use PRIVATE_KEY from the local environment for Sepolia. If it is
        // unset, Foundry can use an unlocked local Anvil sender.
        uint256 deployerKey = vm.envOr("PRIVATE_KEY", uint256(0));
        if (deployerKey == 0) {
            vm.startBroadcast();
        } else {
            vm.startBroadcast(deployerKey);
        }

        counter = new Counter();
        vm.stopBroadcast();

        console2.log("Counter deployed at:", address(counter));
    }
}
