// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {DevOpsTools} from "lib/foundry-devops/src/DevOpsTools.sol";
import {Script, console} from "../lib/forge-std/src/Script.sol";
import {FundMe} from "../src/FundMe.sol";

contract FundFundMe is Script {
    uint256 constant SEND_VAL = 0.1 ether;

    /// @notice Funds a deployed FundMe contract (from most recent deployment artifacts).
    function run() external {
        address mostRecentlyDeployed = DevOpsTools.get_most_recent_deployment(
            "FundMe",
            block.chainid
        );
        run(mostRecentlyDeployed, address(0));
    }

    /// @notice Funds a specific FundMe contract using an optional sender address for broadcasting.
    /// @param fundMeAddress The deployed FundMe contract address to fund.
    /// @param sender The address to use for `vm.startBroadcast(sender)`. If address(0), uses default broadcast signer.
    function run(address fundMeAddress, address sender) public {
        FundMe fundMe = FundMe(payable(fundMeAddress));

        if (sender == address(0)) {
            vm.startBroadcast();
        } else {
            vm.startBroadcast(sender);
        }

        fundMe.fund{value: SEND_VAL}();
        vm.stopBroadcast();

        console.log("FundMe was funded with %s", SEND_VAL);
    }
}
