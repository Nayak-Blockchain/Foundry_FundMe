// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Script} from "forge-std/Script.sol";
import {MockV3Aggregator} from "../test/mocks/MocksV3Aggregator.sol";

contract HelperConfig is Script {
    // if we are on a local chain, we want to use a mock
    // otherwise, we want to use the real price feed address
    NetworkConfig public activeNetworkConfig;

    uint8 public constant DECIMALS = 8;
    int256 public constant INITIAL_ANSWER = 2000e8;
    uint256 public constant ETH_MAINNET_CHAINID = 1;
    uint256 public constant SEPOLIA_CHAINID = 11155111;
    uint256 public constant ANVIL_CHAINID = 31337;


    struct NetworkConfig{
        address pricefeed;
    }

    constructor() {
        if(block.chainid == SEPOLIA_CHAINID){
            activeNetworkConfig = getSepoliaEthConfig();
        } else if(block.chainid == ETH_MAINNET_CHAINID){
            activeNetworkConfig = getEthereumEthConfig();
        } else {
            activeNetworkConfig = getOrCreateAnvilEthConfig();
        }
    }

    function getSepoliaEthConfig() public pure returns (NetworkConfig memory){
        NetworkConfig memory sepoliaConfig = NetworkConfig({
            pricefeed: 0x694AA1769357215DE4FAC081bf1f309aDC325306
        });
        return sepoliaConfig;
    }

    function getEthereumEthConfig() public pure returns (NetworkConfig memory){
        NetworkConfig memory ethConfig = NetworkConfig({pricefeed: 0x5f4eC3Df9cbd43714FE2740f5E3616155c5b8419});
        return ethConfig;
    }

    function getOrCreateAnvilEthConfig() public returns (NetworkConfig memory){
        if(activeNetworkConfig.pricefeed != address(0)){
            return activeNetworkConfig;
        }

        // price feed address
        // 1. Deploy the mocks
        // 2. Return the mock address
        vm.startBroadcast();
        MockV3Aggregator mockPriceFeed = new MockV3Aggregator(DECIMALS, INITIAL_ANSWER);
        vm.stopBroadcast();

        NetworkConfig memory anvilConfig = NetworkConfig({
            pricefeed: address(mockPriceFeed)
        });
        return anvilConfig;
    }
        
}