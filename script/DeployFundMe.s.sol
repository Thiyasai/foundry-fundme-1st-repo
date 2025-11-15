// SPDX-License-Identifier   
pragma solidity ^0.8.18;

import {Script} from "forge-std/Script.sol";
import {FundMe} from "../src/FundMe.sol";
import {HelperConfig} from "./HelperConfig.s.sol";


contract DeployFundMe is Script {
    function run() external returns(FundMe) {
        // before startBroadcast -> not a real tx
        HelperConfig helperConfig = new HelperConfig(); // we dont want to spend gas on deploying this on real chain. it gonnal simulate this
        address ethUSDPriceFeed = helperConfig.activeNetworkConfig();
        // After startBroadcast -> Real tx
        vm.startBroadcast();
        FundMe fundMe = new FundMe(ethUSDPriceFeed);
        vm.stopBroadcast();
        return fundMe;
    }
 
 
}
