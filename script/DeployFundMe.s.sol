// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Script} from "forge-std/Script.sol";
import {FundMe} from "../src/FundMe.sol";
import {HelperConfig} from "./HelperConfig.s.sol";

contract DeployFundMe is Script {
    function run() external returns (FundMe) {
    // Before Start Broadcast --> not a real transaction
    HelperConfig helperConfig = new HelperConfig();
    (address pricefeed) = helperConfig.activeNetworkConfig();
    
    // After Start Broadcast --> real transaction
        vm.startBroadcast();
        FundMe fundMe = new FundMe(pricefeed);
        vm.stopBroadcast();
        return fundMe;
    }
}